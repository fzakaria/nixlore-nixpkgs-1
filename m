From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Fri, 30 May 2025 09:35:47 +0000
Message-ID: <412131.c2921800851@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2921800851
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to echo information from the Discourse thread, people have been able to make the problem go away by logging out and back in again. From an environment variable perspective, this tracks on my systems with this problem:

```
# First login, after boot
echo $GIO_EXTRA_MODULES
> /nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules

# Second login
echo $GIO_EXTRA_MODULES
> /nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/ppngnp1gz4ix110lzibf6bxw8wl7kgjn-gvfs-1.57.2/lib/gio/modules:/nix/store/xmddjql7kr5rkx59pidwgb22lrkalcmg-glib-networking-2.80.1/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules
```

--- 

I've managed to get full dbus logs from each login and I think I can see where this is going wrong. Full logs are attached, but to summarise:

- `systemd-oomd`(?) starts by getting the current environment from `org.freedesktop.systemd1`
```
method call time=1748594369.118633 sender=:1.2 -> destination=org.freedesktop.systemd1 serial=2 path=/org/freedesktop/systemd1; interface=org.freedesktop.DBus.Properties; member=Get
   string "org.freedesktop.systemd1.Manager"
   string "Environment"
```
- This returns all environment variables at login time, including GIO_EXTRA_MODULES. On first login, GIO_EXTRA_MODULES is actually set *correctly* to contain 3 different paths
```
method return time=1748594369.118768 sender=:1.0 -> destination=:1.2 serial=5 reply_serial=2
   variant       array [
         # envvars...
         string "GIO_EXTRA_MODULES=/nix/store/ppngnp1gz4ix110lzibf6bxw8wl7kgjn-gvfs-1.57.2/lib/gio/modules:/nix/store/xmddjql7kr5rkx59pidwgb22lrkalcmg-glib-networking-2.80.1/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules"
         # more envvars...
   ]
```
- `systemd-logind` (working under the name `:1.3`) then calls dbus' `UpdateActivationEnvironment` method with the *wrong* variable, resetting GIO_EXTRA_MODULES to only contain one of the 3 paths
```
method call time=1748594369.156822 sender=:1.3 -> destination=org.freedesktop.DBus serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=UpdateActivationEnvironment
   array [
      # envvars to set...
      dict entry(
         string "GIO_EXTRA_MODULES"
         string "/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules"
      )
      # more envvars to set...
   ]
```
- Other environment gets/sets follow, now using GIO_EXTRA_MODULES set as above

I'm not experienced enough at reading these logs to know exactly what triggers the resetting of GIO_EXTRA_MODULES, but this seems to propagate all the way through to completed login. At no point in the dbus log does the same `dconf-0.40.0` path get repeated 2 more times like it is once I `echo $GIO_EXTRA_MODULES` after login, so this must be added by another process.

By contrast, on second login:

- The current environment at the start of the log is set *incorrectly*
```
method call time=1748594427.847624 sender=:1.2 -> destination=org.freedesktop.systemd1 serial=2 path=/org/freedesktop/systemd1; interface=org.freedesktop.DBus.Properties; member=Get
   string "org.freedesktop.systemd1.Manager"
   string "Environment"
method return time=1748594427.847823 sender=:1.1 -> destination=:1.2 serial=5 reply_serial=2
   variant       array [
         # envvars...
         string "GIO_EXTRA_MODULES=/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules"
         # more envvars...
   ]
```
- The call to `UpdateActivationEnvironment` sets GIO_EXTRA_MODULES correctly, and this propagates through the rest of the login
```
method call time=1748594427.877351 sender=:1.3 -> destination=org.freedesktop.DBus serial=2 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=UpdateActivationEnvironment
   array [
      # envvars to set...
            dict entry(
         string "GIO_EXTRA_MODULES"
         string "/nix/store/ppngnp1gz4ix110lzibf6bxw8wl7kgjn-gvfs-1.57.2/lib/gio/modules:/nix/store/xmddjql7kr5rkx59pidwgb22lrkalcmg-glib-networking-2.80.1/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules"
      )
      # more envvars to set...
   ]
```

Again, the `dconf-0.40.0` path is never duplicated in this log, so this must happen afterwards.

---

If someone with more knowledge of systemd and dbus can weigh in, it would be very helpful. As far as I can tell, `systemd-logind` is responsible for setting GIO_EXTRA_MODULES incorrectly after first login, but then correctly after second.

[dbus-monitor-login1.log](https://github.com/user-attachments/files/20518343/dbus-monitor-login1.log)

[dbus-monitor-login2.log](https://github.com/user-attachments/files/20518346/dbus-monitor-login2.log)

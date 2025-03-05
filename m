From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 04:11:02 +0000
Message-ID: <386060.c2699757473@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2699757473
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
-      security = {
-        apparmor.enable = appArmor;
-        dbus.apparmor = lib.optionalString appArmor "enabled";
-      };
+      security.apparmor.enable = appArmor;
+
+      services.dbus.apparmor = lib.optionalString appArmor "enabled";

```
But that's not enough to get things working. The tests fail on dnsmasq getting blocked.
```
vm-test-run-incus> machine # [   18.050936] audit: type=1400 audit(1741144712.157:8): apparmor="DENIED" operation="open" class="file" profile="incus_dnsmasq-incusbr0_</var/lib/incus>" name="/nix/store/0hwjxv6z4myq1s2ncj1kapbb8vzbj15p-dbus-1.14.10-lib/lib/libdbus-1.so.3.32.4" pid=1049 comm="dnsmasq" requested_mask="r" denied_mask="r" fsuid=0 ouid=0
```

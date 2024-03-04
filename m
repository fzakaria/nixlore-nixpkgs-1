From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gscan2pdf`: can not open Edit->Preferences
Date: Mon, 04 Mar 2024 07:19:51 +0000
Message-ID: <292991.c1975879411@nixpkgs.nixlore.dev>
In-Reply-To: <292991@nixpkgs.nixlore.dev>
References: <292991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292991#issuecomment-1975879411
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running the i3 window manager. Gnome has a settings deamon. I tried:

```nix
  environment.systemPackages = [
    pkgs.gnome.gnome-settings-daemon
  ];
```

with 

```nix
services.gnome.gnome-settings-daemon.enable = true;
```

but it did not help. I still get

```
(net.sourceforge.gscan2pdf:9839): Gtk-CRITICAL **: 09:10:01.793: gtk_spin_button_new_with_range: assertion 'step != 0.0' failed
WARN - *** unhandled exception in callback:
***   Can't call method "set_value" on an undefined value at /nix/store/f9va0gsg0v8xy456rs56ih4x6bkwi11r-perl5.38.2-gscan2pdf-2.13.2/bin/..gscan2pdf-wrapped-wrapped line 7338.
***  ignoring at /nix/store/467iarwraj548d030mfxx6nll0n19x2j-perl5.38.2-Glib-Object-Introspection-0.051/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 67.
```
and no _Edit->Preferences_ dialogue appears.

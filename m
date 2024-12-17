From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-online-accounts: fix cross compilation
Date: Tue, 17 Dec 2024 09:55:44 +0000
Message-ID: <365814.rc1888223990@nixpkgs.nixlore.dev>
In-Reply-To: <365814.rc1888174614@nixpkgs.nixlore.dev>
References: <365814@nixpkgs.nixlore.dev> <365814.rc1888174614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365814#discussion_r1888223990
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-online-accounts/package.nix b/pkgs/by-name/gn/gnome-online-accounts/package.nix
> @@ -73,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs =
>      [
> +      dbus # used with pkg-config to install dbus service/s

yeah the comment confuses more than helps (updated the PR to remove it). seems it was referring to this part of the upstream build script:
```meson
dbus_dep = dependency('dbus-1')
dbus_service_dir = dbus_dep.get_variable(pkgconfig: 'session_bus_services_dir',
                                         pkgconfig_define: ['datadir', goa_datadir])
```
they use it to know which directory to install the dbus service files into, since different distros might configure dbus differently with regards to that.

we definitely want the host dbus here though (`buildInputs`), since it's the host dbus which will be looking for these service files at runtime.

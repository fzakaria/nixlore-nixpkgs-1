From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: symlink CLI programs to bin output on Darwin
Date: Fri, 21 Mar 2025 10:49:38 +0000
Message-ID: <391340.rc2007326191@nixpkgs.nixlore.dev>
In-Reply-To: <391340.patch.586a0dbd76da@nixpkgs.nixlore.dev>
References: <391340@nixpkgs.nixlore.dev> <391340.patch.586a0dbd76da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391340#discussion_r2007326191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
> @@ -110,11 +110,20 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>  
> -  # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
> -  postInstall = lib.optionalString withKeePassBrowser ''
> -    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
> -    substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
> -  '';
> +  postInstall = lib.concatStringsSep "\n" [

I think that `lib.concatStrings` would be enough here.
I think it is even more common to use `+`.

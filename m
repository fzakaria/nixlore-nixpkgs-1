From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: package from source
Date: Sat, 03 Aug 2024 08:40:12 +0000
Message-ID: <330251.rc1702627727@nixpkgs.nixlore.dev>
In-Reply-To: <330251.patch.b7cba6a511e6@nixpkgs.nixlore.dev>
References: <330251@nixpkgs.nixlore.dev> <330251.patch.b7cba6a511e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330251#discussion_r1702627727
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -1,141 +1,83 @@
> [...]
>      runHook postInstall
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "armcord";
> +      desktopName = "ArmCord";
> +      exec = "${placeholder "out"}/bin/armcord %U";

If possible, .desktop files shouldn't contain absolute paths, just the binary name.

I'm not able to test this ATM, but `placeholder` doesn't always behave as you'd expect when not used directly in the main derivation.
(Though, if you don't use the absolute path, you won't have to worry about it)

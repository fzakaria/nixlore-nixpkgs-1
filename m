From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-rc.1
Date: Fri, 26 Apr 2024 15:02:34 +0000
Message-ID: <306959.rc1581162378@nixpkgs.nixlore.dev>
In-Reply-To: <306959.patch.a6b8550e3f60@nixpkgs.nixlore.dev>
References: <306959@nixpkgs.nixlore.dev> <306959.patch.a6b8550e3f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306959#discussion_r1581162378
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -220,16 +216,16 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      homepage = "https://www.zrythm.org";
>      description = "Automated and intuitive digital audio workstation";
> -    maintainers = with maintainers; [ tshaynik magnetophon yuu ];
> +    maintainers = with maintainers; [ tshaynik magnetophon yuu astavie ];
>      platforms = platforms.linux;

Could add `broken = stdenv.isDarwin;` and change this line to `platforms.unix` (like what's done [here](https://github.com/NixOS/nixpkgs/blob/7bb2ccd8cdc44c91edba16c48d2c8f331fb3d856/pkgs/applications/audio/sonobus/default.nix#L83-L84)) because zrythm runs on macos but we don't have the framework to build it written.

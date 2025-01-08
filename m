From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: add update script; 0.30.0 -> 0.31.2
Date: Wed, 08 Jan 2025 13:46:26 +0000
Message-ID: <370167.rc1907208050@nixpkgs.nixlore.dev>
In-Reply-To: <370167.rc1907204510@nixpkgs.nixlore.dev>
References: <370167@nixpkgs.nixlore.dev> <370167.rc1907204510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370167#discussion_r1907208050
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splitcode/package.nix b/pkgs/by-name/sp/splitcode/package.nix
> @@ -36,12 +35,18 @@ stdenv.mkDerivation {
> [...]
>      homepage = "https://github.com/pachterlab/splitcode";
>      license = lib.licenses.bsd2;
>      platforms = lib.platforms.all;
>      maintainers = with lib.maintainers; [ zimward ];
>      mainProgram = "splitcode";
> +    badPlatforms = [
> +      # Test hangs indefinitely. See https://github.com/pachterlab/splitcode/issues/31
> +      "aarch64-linux"

I would have been fine with this, but [@zimward prefered to disable it entirely rather than shipping a malfunctioning package](https://github.com/NixOS/nixpkgs/pull/370167#issuecomment-2577614190).

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flent: convert to unittestCheckHook and add passthru.updateScript
Date: Thu, 05 Dec 2024 15:06:37 +0000
Message-ID: <361633.rc1871550470@nixpkgs.nixlore.dev>
In-Reply-To: <361633.rc1871333713@nixpkgs.nixlore.dev>
References: <361633@nixpkgs.nixlore.dev> <361633.rc1871333713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361633#discussion_r1871550470
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
> @@ -56,11 +43,13 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  passthru.updateScript = nix-update-script { };
>    meta = {
>      description = "FLExible Network Tester";
>      homepage = "https://flent.org";
>      license = lib.licenses.gpl3;
>      maintainers = with lib.maintainers; [ mmlb ];
>      mainProgram = "flent";
> +    platforms = lib.platforms.linux;

Would be better to mark `badPlatforms = lib.platforms.darwin` then.

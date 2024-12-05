From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flent: convert to unittestCheckHook and add passthru.updateScript
Date: Thu, 05 Dec 2024 14:33:51 +0000
Message-ID: <361633.rc1871494379@nixpkgs.nixlore.dev>
In-Reply-To: <361633.rc1871333713@nixpkgs.nixlore.dev>
References: <361633@nixpkgs.nixlore.dev> <361633.rc1871333713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361633#discussion_r1871494379
X-GitHub-Login: mmlb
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

This package has never been enabled for macos due to xvfb-run, now that I removed that the tests fail so I explicitly limited to linux for now and will try to figure out the tests issue on macos layer.

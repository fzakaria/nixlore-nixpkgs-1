From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: skip test test_open_workspace_with_directory
Date: Sat, 05 Jul 2025 10:25:37 +0000
Message-ID: <422680.rc2187073651@nixpkgs.nixlore.dev>
In-Reply-To: <422680.patch.7dc50f45d3ca@nixpkgs.nixlore.dev>
References: <422680@nixpkgs.nixlore.dev> <422680.patch.7dc50f45d3ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422680#discussion_r2187073651
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -229,6 +229,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    checkFlags =
>      [
>        # Flaky: unreliably fails on certain hosts (including Hydra)
> +      "--skip=zed::open_listener::tests::test_open_workspace_with_directory"

Please put it behind `lib.optionals stdenv.hostPlatform.isDarwin` for now, until we get confirmation it also fails on Linux (which does not appear to be the case)

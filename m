From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:28:06 +0000
Message-ID: <335751.rc1742353602@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.f70fb77ea187@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.f70fb77ea187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742353602
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "test-app";
> +  inherit (cargo-tauri) version src;
> +
> +  # Basic example provided by upstream
> +  sourceRoot = "${src.name}/examples/workspace";

I'd avoid this use of `src.name` -- it feels incidental. See also https://github.com/NixOS/nixpkgs/issues/277994

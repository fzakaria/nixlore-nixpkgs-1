From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Mon, 23 Jun 2025 17:15:03 +0000
Message-ID: <419028.rc2162093229@nixpkgs.nixlore.dev>
In-Reply-To: <419028.rc2162045416@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev> <419028.rc2162045416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028#discussion_r2162093229
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    nativeBuildInputs = [
> +      zig.hook
> +    ];
> +    sourceRoot = "${src.name}/src/fakeeditor";
> +    passthru.mainProgram = "fakeeditor";
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {

Fakeeditor helper needs to be built from source anyway. And doing the patching on a minifed js file (from marketplace) seems awful. And would mean using two separate src (also messy).

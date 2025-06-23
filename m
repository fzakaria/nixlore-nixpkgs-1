From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Mon, 23 Jun 2025 17:02:40 +0000
Message-ID: <419028.rc2162074936@nixpkgs.nixlore.dev>
In-Reply-To: <419028.rc2162045416@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev> <419028.rc2162045416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028#discussion_r2162074936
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

https://github.com/NixOS/nixpkgs/pull/410618#discussion_r2148457513
Because of the comment I received here I thought, when building from source it is best practice to use stdenv when possible. And the general I though moving away from special builders to stdenv with hooks is preferred where possible?

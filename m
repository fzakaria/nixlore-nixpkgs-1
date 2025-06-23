From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Mon, 23 Jun 2025 17:08:54 +0000
Message-ID: <419028.rc2162083847@nixpkgs.nixlore.dev>
In-Reply-To: <419028.rc2162045416@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev> <419028.rc2162045416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028#discussion_r2162083847
X-GitHub-Login: drupol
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

@emaryn what do you think? IMO, while building from source is the preferred way, I would not build extensions from sources and use the builder in place.

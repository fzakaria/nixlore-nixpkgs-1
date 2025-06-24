From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Tue, 24 Jun 2025 12:24:17 +0000
Message-ID: <419028.rc2163847610@nixpkgs.nixlore.dev>
In-Reply-To: <419028.rc2162045416@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev> <419028.rc2162045416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028#discussion_r2163847610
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

With `vscode-utils.buildVscodeExtension`, I would need to build a VSIX in a separate derivation and then unpack it with `vscode-utils.buildVscodeExtension`, because I can only override the configure and build phases. The only thing `vscode-utils.buildVscodeExtension` does in that case is passthru `vscodeExtPublisher`, `vscodeExtName`, and `vscodeExtUniqueId`, providing `installPrefix` and enforcing the `vscode-extension-` pname prefix. The only strong argument I can think of for `vscode-utils.buildVscodeExtension` in this case would be a allays use the default builder policy (and the LLDB extension contradicts that).

How should I proceed? Is [https://github.com/NixOS/nixpkgs/commit/11c36334bfebed78ee32b8de333938c57a703f15](https://github.com/NixOS/nixpkgs/commit/11c36334bfebed78ee32b8de333938c57a703f15) preferred, or this [https://github.com/NixOS/nixpkgs/commit/f3022889189d90c5a4c85a07fd064d202c98ffc9](https://github.com/NixOS/nixpkgs/commit/f3022889189d90c5a4c85a07fd064d202c98ffc9)?

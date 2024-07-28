From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions: Add various C# extensions
Date: Sun, 28 Jul 2024 16:41:07 +0000
Message-ID: <329948.rc1694280601@nixpkgs.nixlore.dev>
In-Reply-To: <329948.rc1694263301@nixpkgs.nixlore.dev>
References: <329948@nixpkgs.nixlore.dev> <329948.rc1694263301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329948#discussion_r1694280601
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3109,6 +3121,62 @@ let
> [...]
> +        nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +        buildInputs = [
> +          stdenv.cc.cc.lib
> +          zlib
> +        ];
> +        meta = {
> +          license = lib.licenses.unfree;
> +          platforms = [

Would that not include `i686` `riscv` `powerpc` etc, which isn't supported by the extension?

From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lsp: 1.19.0 -> 1.21.0
Date: Wed, 15 Jan 2025 06:27:17 +0000
Message-ID: <373932.rc1916004402@nixpkgs.nixlore.dev>
In-Reply-To: <373932.patch.12ccfd955c62@nixpkgs.nixlore.dev>
References: <373932@nixpkgs.nixlore.dev> <373932.patch.12ccfd955c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373932#discussion_r1916004402
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
> @@ -9,7 +9,9 @@
>    lib,
>    ocaml,
>    version ?
> -    if lib.versionAtLeast ocaml.version "5.02" then
> +    if lib.versionAtLeast ocaml.version "5.2" then
> +      "1.21.0"
> +    else if lib.versionAtLeast ocaml.version "5.02" then

"5.02" and "5.2" are equal versions. Only one test is necessary.

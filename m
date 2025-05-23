From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.decoders: init at 1.0.0 with dependencies
Date: Fri, 23 May 2025 10:57:21 +0000
Message-ID: <409636.rc2104344779@nixpkgs.nixlore.dev>
In-Reply-To: <409636.patch.8ef3f194313e@nixpkgs.nixlore.dev>
References: <409636@nixpkgs.nixlore.dev> <409636.patch.8ef3f194313e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409636#discussion_r2104344779
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/decoders-jsonaf/default.nix b/pkgs/development/ocaml-modules/decoders-jsonaf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "decoders-jsonaf";
> +
> +  # sub-package built separately from the same source
> +  inherit (decoders) src version;
> +
> +  minimalOCamlVersion = "4.10.0";

```suggestion
  minimalOCamlVersion = "4.11.0";
```
`jsonaf` is not available in `nixpkgs` for OCaml < 4.11.

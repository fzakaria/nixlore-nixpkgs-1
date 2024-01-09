From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.trace:_0.3_=E2=86=92_0.5?=
Date: Tue, 09 Jan 2024 23:00:00 +0000
Message-ID: <279671.rc1446707428@nixpkgs.nixlore.dev>
In-Reply-To: <279671.patch.8bf17d903dfc@nixpkgs.nixlore.dev>
References: <279671@nixpkgs.nixlore.dev> <279671.patch.8bf17d903dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279671#discussion_r1446707428
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/trace/tef.nix b/pkgs/development/ocaml-modules/trace/tef.nix
> @@ -4,6 +4,12 @@ buildDunePackage {
>    pname = "trace-tef";
>    inherit (trace) src version;
>  
> +  minimalOCamlVersion = "4.12";
> +
> +  postPatch = ''
> +    substituteInPlace src/tef/dune --replace 'atomic ' ""

Please add a comment explaining why

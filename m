From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 12:27:12 +0000
Message-ID: <406555.rc2426201622@nixpkgs.nixlore.dev>
In-Reply-To: <406555.r3331394415@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.r3331394415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426201622
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlnat/default.nix b/pkgs/development/ocaml-modules/ocamlnat/default.nix
> @@ -7,9 +7,6 @@
>    ounit,
>  }:
>  
> -# https://github.com/bmeurer/ocamlnat/issues/3
> -assert lib.versionOlder ocaml.version "4";

Should we keep the comment on meta.broken, too?

I also wonder whether we still have ocaml < 4 in tree? I don't think so, so maybe this whole package should just be dropped.

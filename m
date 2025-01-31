From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mustache:_3.1.0_->_3.3.0,_ocamlPa?= =?utf-8?q?ckages.mustache-cli:_i=E2=80=A6?=
Date: Fri, 31 Jan 2025 05:57:52 +0000
Message-ID: <377574.rc1936720247@nixpkgs.nixlore.dev>
In-Reply-To: <377574.rc1932826633@nixpkgs.nixlore.dev>
References: <377574@nixpkgs.nixlore.dev> <377574.rc1932826633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377574#discussion_r1936720247
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
> @@ -2,34 +2,34 @@
> [...]
> -    sha256 = "19v8rk8d8lkfm2rmhdawfgadji6wa267ir5dprh4w9l1sfj8a1py";
> -  };
> -
> -  nativeBuildInputs = [ menhir ];
> -  buildInputs = [ ezjsonm ];
> -  propagatedBuildInputs = [ menhirLib ];
> -
> +import ./base.nix {

The cli needs mustache to test, but the mustache needs mustache-cli to test. It is a recursive structure, so I moved this to a base.nix, and added the option to enable/disable running tests.

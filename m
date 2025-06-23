From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Mon, 23 Jun 2025 05:22:05 +0000
Message-ID: <418547.rc2160738441@nixpkgs.nixlore.dev>
In-Reply-To: <418547.rc2160195501@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev> <418547.rc2160195501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#discussion_r2160738441
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    mdx.bin
> +  ];
> +
> +  # Error: Library "mdx.top" not found.
> +  doCheck = false;

Yes. You must add `mdx` to the `checkInputs`.

The default version of `mdx` is built with a specific version of `logs` (for good reasons) which make it incompatible with your build environment. You can get a working `mdx` as follows:

~~~
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1883,7 +1883,9 @@ let

         slug = callPackage ../development/ocaml-modules/slug { };

-        smtml = callPackage ../development/ocaml-modules/smtml { };
+        smtml = callPackage ../development/ocaml-modules/smtml {
+          mdx = mdx.override { inherit logs; };
+        };
~~~

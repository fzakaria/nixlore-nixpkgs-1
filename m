From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.kappa-{agents,binaries,library,server}: init at 4.1-unstable-2023-11-30
Date: Tue, 05 Dec 2023 13:13:51 +0000
Message-ID: <272170.rc1415590515@nixpkgs.nixlore.dev>
In-Reply-To: <272170.patch.893f97d5c2b7@nixpkgs.nixlore.dev>
References: <272170@nixpkgs.nixlore.dev> <272170.patch.893f97d5c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272170#discussion_r1415590515
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kappa-server/default.nix b/pkgs/development/ocaml-modules/kappa-server/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "kappa-server";
> +  inherit (kappa-binaries) version src;
> +
> +  nativeBuildInputs = [
> +    atdgen
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  buildInputs = [
```

This derivation only produces a binary. The OCaml libraries used for building it need not be propagated.

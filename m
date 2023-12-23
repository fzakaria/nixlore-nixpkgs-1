From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.kqueue: init at 0.3.0
Date: Sat, 23 Dec 2023 14:06:43 +0000
Message-ID: <276109.rc1435613021@nixpkgs.nixlore.dev>
In-Reply-To: <276109.patch.b3cfda8184b1@nixpkgs.nixlore.dev>
References: <276109@nixpkgs.nixlore.dev> <276109.patch.b3cfda8184b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276109#discussion_r1435613021
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kqueue/default.nix b/pkgs/development/ocaml-modules/kqueue/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-MKRCyN6q9euTEgHIhldGGH8FwuLblWYNG+SiCMWBP6Y=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    dune-configurator
> +    ppx_expect
> +    ppx_optcomp
> +  ];

None of these libraries need to be propagated (i.e., use `buildInputs` in place of `propagatedBuildInputs`).

Moreover, `ppx_expect` belongs to `checkInputs`.

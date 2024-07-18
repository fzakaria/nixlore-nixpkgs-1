From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.elm-extraction: init at 0.1.0
Date: Thu, 18 Jul 2024 12:47:45 +0000
Message-ID: <326305.rc1682778413@nixpkgs.nixlore.dev>
In-Reply-To: <326305.patch.2a6802e59615@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev> <326305.patch.2a6802e59615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305#discussion_r1682778413
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/elm-extraction/default.nix b/pkgs/development/coq-modules/elm-extraction/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
> +  release."0.1.0".rev = "v0.1.0";
> +
> +  releaseRev = v: "v${v}";
> +
> +  propagatedBuildInputs = [ coq.ocamlPackages.findlib metacoq ];
> +
> +  patchPhase = ''patchShebangs ./tests/process-extraction-examples.sh'';

It is often preferred to leave the `patchPhase` as is and to set `postPatch` instead.

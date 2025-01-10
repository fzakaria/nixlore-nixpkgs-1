From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mldonkey: fix the build with GCC 14
Date: Fri, 10 Jan 2025 20:30:20 +0000
Message-ID: <372734.rc1911278903@nixpkgs.nixlore.dev>
In-Reply-To: <372734.patch.462b281abdfb@nixpkgs.nixlore.dev>
References: <372734@nixpkgs.nixlore.dev> <372734.patch.462b281abdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372734#discussion_r1911278903
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
> @@ -40,12 +41,18 @@ stdenv.mkDerivation rec {
> [...]
> -    camlp4
> -  ];
> +  nativeBuildInputs =
> +    (with ocamlPackages; [
> +      ocaml
> +      camlp4
> +    ])
> +    ++ [ wget ];

I don't think `wget` is needed, though?

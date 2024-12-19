From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars is not needed on setup.sh since 15103e5e5
Date: Thu, 19 Dec 2024 19:30:10 +0000
Message-ID: <366611.rc1893033914@nixpkgs.nixlore.dev>
In-Reply-To: <366611.patch.16b2a2fdca4b@nixpkgs.nixlore.dev>
References: <366611@nixpkgs.nixlore.dev> <366611.patch.16b2a2fdca4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366611#discussion_r1893033914
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
> @@ -80,9 +80,7 @@ mkDerivation {
>      "buildPhase"
>      "fixupPhase"
>    ];
> -  setupNew = replaceVars ../../stdenv/generic/setup.sh {
> -    inherit gcc;
> -  };
> +  setupNew = ../../stdenv/generic/setup.sh;

I think the `gcc ? stdenv.cc` argument further up can now also be removed.

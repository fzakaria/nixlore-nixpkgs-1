From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbrf: fix build
Date: Fri, 10 Nov 2023 19:07:00 +0000
Message-ID: <266190.rc1389791833@nixpkgs.nixlore.dev>
In-Reply-To: <266190.patch.d1e490d87dc1@nixpkgs.nixlore.dev>
References: <266190@nixpkgs.nixlore.dev> <266190.patch.d1e490d87dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266190#discussion_r1389791833
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openbrf/default.nix b/pkgs/applications/misc/openbrf/default.nix
> @@ -1,6 +1,22 @@
> [...]
> +    };
> +    propagatedBuildInputs = [ ];
> +    installPhase = ''
> +      mkdir -p $out/include
> +      cp -r vcg wrap eigenlib $out/include
> +    '';
> +  });
> +in

I think i prefer the prior fix, with the patches, just add a comment stating upstream is inactive.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frozendict: 2.3.8 -> 2.3.9
Date: Thu, 30 Nov 2023 14:56:23 +0000
Message-ID: <269547.rc1410798488@nixpkgs.nixlore.dev>
In-Reply-To: <269547.patch.96a1dd0fa705@nixpkgs.nixlore.dev>
References: <269547@nixpkgs.nixlore.dev> <269547.patch.96a1dd0fa705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269547#discussion_r1410798488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
> @@ -8,18 +8,30 @@
> [...]
> +      export CIBUILDWHEEL=1
> +      export FROZENDICT_PURE_PY=0
> +    else
> +      export CIBUILDWHEEL=0
> +      export FROZENDICT_PURE_PY=1
> +    fi
> +  '';
> +

i tried to make the env variables attributes so one could query if they were going to get the pure python or c implementation, but my implementation was incomplete, more complected and involved creating and updating a json file and maybe took me some number of hours...

https://gist.github.com/a-n-n-a-l-e-e/2cf5b4d05a85472cc8dedce5173222e0

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disallow output changes in `installCheckPhase`
Date: Thu, 11 Apr 2024 14:20:09 +0000
Message-ID: <303361.rc1561108429@nixpkgs.nixlore.dev>
In-Reply-To: <303361.patch.07e3b36883f0@nixpkgs.nixlore.dev>
References: <303361@nixpkgs.nixlore.dev> <303361.patch.07e3b36883f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303361#discussion_r1561108429
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -86,6 +86,25 @@ with pkgs;
> [...]
> +        config = {
> +          setupScript = "${
> +            let oldPkgsStr = builtins.fetchGit { url = ../..; ref = pkgs.config.baseCommit; };
> +                oldPkgsPath = /. + builtins.unsafeDiscardStringContext (oldPkgsStr);
> +            in oldPkgsPath + "/pkgs/stdenv/generic/setup.sh"
> +          }";
> +        };
> +    };

I imagine other tests might start using this at some point :)

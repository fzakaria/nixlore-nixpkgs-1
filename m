From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Fri, 24 Jan 2025 10:19:49 +0000
Message-ID: <311181.rc1928458069@nixpkgs.nixlore.dev>
In-Reply-To: <311181.rc1928351790@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev> <311181.rc1928351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#discussion_r1928458069
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
> @@ -10,7 +10,6 @@ import ./make-test-python.nix (
>        install -D -t $out key.pem cert.pem
>      '';
>  
> -    # Git repositories paths in Gitolite.

@alyssais, yes, Gitolite is no longer used since https://github.com/NixOS/nixpkgs/pull/373522, and the `gitRepositories` name is already self descripting, but I'll remove the use of `basenameOf` which is no longer useful without Gitolite being used.

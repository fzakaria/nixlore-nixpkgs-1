From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: disable tests on FreeBSD
Date: Wed, 15 May 2024 08:26:49 +0000
Message-ID: <311783.rc1601184550@nixpkgs.nixlore.dev>
In-Reply-To: <311783.patch.c6ef3bd36237@nixpkgs.nixlore.dev>
References: <311783@nixpkgs.nixlore.dev> <311783.patch.c6ef3bd36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311783#discussion_r1601184550
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      python3
>    ];
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isFreeBSD;  # one test is flaky on FreeBSD. TODO: disable more granularly or fix

Is it not possible to disable that one test?  And is it a Nix-specific problem?  If not, does upstream care about FreeBSD?  Could it be reported?

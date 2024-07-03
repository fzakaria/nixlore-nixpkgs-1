From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Wed, 03 Jul 2024 22:07:50 +0000
Message-ID: <308377.rc1664862424@nixpkgs.nixlore.dev>
In-Reply-To: <308377.rc1664833648@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev> <308377.rc1664833648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#discussion_r1664862424
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -144,7 +144,7 @@ in
>  
>  , meta ? {}
>  
> -, doCheck ? config.doCheckByDefault or false
> +, doCheck ? true

Ah, yes. Removing this line from the set pattern is a better solution to such confusion.

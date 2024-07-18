From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Thu, 18 Jul 2024 10:01:45 +0000
Message-ID: <326094.rc1682572202@nixpkgs.nixlore.dev>
In-Reply-To: <326094.patch.74fd490acc8d@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.patch.74fd490acc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1682572202
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -35,14 +35,22 @@ let
>        fi
>        mkdir -p "$out/bin"
>  
> +      rm -f $out/bin/.*-wrapped

Are we sure that every wrapped executable in all of `paths` are python scripts? Otherwise this seems risky to me, but i might be missing something?

A short comment explaining why this is needed and safe would be appreciated. Is it just for the check below?

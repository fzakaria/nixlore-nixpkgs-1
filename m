From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: ignore warnings by default
Date: Tue, 26 Nov 2024 05:15:39 +0000
Message-ID: <292350.rc1857784422@nixpkgs.nixlore.dev>
In-Reply-To: <292350.patch.0da237c00935@nixpkgs.nixlore.dev>
References: <292350@nixpkgs.nixlore.dev> <292350.patch.0da237c00935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292350#discussion_r1857784422
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -33,6 +33,10 @@ function pytestCheckPhase() {
>  
>      # Compose arguments
>      args=" -m pytest"
> +    if [ -n "$dontIgnoreWarnings-}" ]; then

This reads as "if not empty don't ignore warnings", which is a lot of negatives. Would `if [ -z "$showWarnings-}" ]` (which can be read as "if empty show warnings") be possible instead?

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-rebuild-ng: enable more lints
Date: Fri, 07 Feb 2025 10:31:48 +0000
Message-ID: <379975.rc1946316516@nixpkgs.nixlore.dev>
In-Reply-To: <379975.patch.51bbfaa71063@nixpkgs.nixlore.dev>
References: <379975@nixpkgs.nixlore.dev> <379975.patch.51bbfaa71063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379975#discussion_r1946316516
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -433,14 +433,14 @@ def get_generation_info(generation: Generation) -> GenerationJson:
>          )
>          try:
>              nixos_version = (generation_path / "nixos-version").read_text().strip()
> -        except IOError as ex:
> +        except OSError as ex:

Technically what we want here is an `FileNotFoundError` instead because this is the only case that I can think that this can genuinely happen. But at the same time not sure how much this is worth it changing, considering that we can still debug the error if we look at the stack trace from the log if we want.

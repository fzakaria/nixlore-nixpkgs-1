From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: simplify check-related attribute inheritance
Date: Fri, 07 Mar 2025 08:49:12 +0000
Message-ID: <386489.rc1984677391@nixpkgs.nixlore.dev>
In-Reply-To: <386489.rc1983702186@nixpkgs.nixlore.dev>
References: <386489@nixpkgs.nixlore.dev> <386489.rc1983702186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386489#discussion_r1984677391
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -437,24 +439,14 @@ let
>        installCheckPhase = attrs.checkPhase;
>      }
>      // optionalAttrs (attrs.doCheck or true) (
> -      optionalAttrs (disabledTestPaths != [ ]) {
> -        disabledTestPaths = disabledTestPaths;
> -      }

I updated it to adopt the name `getOptionalAttrs` here from the suggestions in #269586.

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: simplify check-related attribute inheritance
Date: Thu, 06 Mar 2025 18:05:47 +0000
Message-ID: <386489.rc1983833514@nixpkgs.nixlore.dev>
In-Reply-To: <386489.rc1983702186@nixpkgs.nixlore.dev>
References: <386489@nixpkgs.nixlore.dev> <386489.rc1983702186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386489#discussion_r1983833514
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

> If we are OK with a change like this, would we also be OK with using the `getExistingAttrs` function a few lines further up, where `dependencies`, `optional-dependencies` and `build-system` do something very similar?

In #376372, I make `build-system`, `dependencies`, and `optional-dependencies` always pass via `passthru` even if they are specified empty or unspecified. Python packages doesn't necessarily use `pytestCheckHook`, but they always need to specify their dependencies.

> Also, could this `getExistingAttrs` function be useful enough to put into `lib`? This seems like a pattern that should come up more often elsewhere, too.

You bet. I proposed it in #269586, but the naming and interface seems under discussions.

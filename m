From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 01:01:35 +0000
Message-ID: <290081.rc1503503065@nixpkgs.nixlore.dev>
In-Reply-To: <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503503065
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -50,6 +50,42 @@ getAllOutputNames() {
>  ######################################################################
>  # Hook handling.
>  
> +# Log a hook, to be run before the hook is actually called.
> +# logging for "implicit" hooks -- the ones specified directly
> +# in derivation's arguments -- is done in _callImplicitHook instead.

```suggestion
# This only logs explicit hooks; "implicit" hooks, those specified directly
# in a derivation's arguments, are logged in `_callImplicitHook` instead.
```

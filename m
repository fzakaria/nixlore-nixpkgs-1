From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use breakpointHook to debug tests with pdb & ssh; add `dump()` function
Date: Sun, 23 Mar 2025 11:27:18 +0000
Message-ID: <392117.rc2009084631@nixpkgs.nixlore.dev>
In-Reply-To: <392117.patch.22ec464bc501@nixpkgs.nixlore.dev>
References: <392117@nixpkgs.nixlore.dev> <392117.patch.22ec464bc501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392117#discussion_r2009084631
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
> @@ -48,6 +48,10 @@ def error(self, *args, **kwargs) -> None:  # type: ignore
>      def log_test_error(self, *args, **kwargs) -> None:  # type:ignore
>          pass
>  
> +    @abstractmethod
> +    def dump(self, *args, **kwargs) -> None:  # type:ignore

I'm not convinced by this new `dump` function, the `print` function is basically universal to print something out and I don't see the point of having it not have the 'provenance' prefix by default 🤔

I believe the _default_ behavior should be to have the prefix.
And for special cases we could expose the non-prefix print as `raw_print`/`direct_print`/`original_print` ?

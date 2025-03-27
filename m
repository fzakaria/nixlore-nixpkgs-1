From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use breakpointHook to debug tests with pdb & ssh; add `dump()` function
Date: Thu, 27 Mar 2025 22:05:20 +0000
Message-ID: <392117.rc2017657045@nixpkgs.nixlore.dev>
In-Reply-To: <392117.rc2009084631@nixpkgs.nixlore.dev>
References: <392117@nixpkgs.nixlore.dev> <392117.rc2009084631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392117#discussion_r2017657045
X-GitHub-Login: Ma27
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

So, on one hand I agree. OTOH I think it's kinda weird to override `print()` and give it special behavior (unless `file=` is set).

For me, this was the less intrusive/controversial change, but I'm very open to do what @bew suggested. What do the maintainers think?

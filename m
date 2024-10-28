From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Mon, 28 Oct 2024 13:05:51 +0000
Message-ID: <351734.rc1819025288@nixpkgs.nixlore.dev>
In-Reply-To: <351734.rc1818168395@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.rc1818168395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1819025288
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
> @@ -15,4 +15,4 @@ setuptoolsRustSetup() {
>      export CARGO_TARGET_@cargoLinkerVar@_LINKER=@targetLinker@
>  }
>  
> -preConfigureHooks+=(setuptoolsRustSetup)
> +appendToVar preConfigureHooks setuptoolsRustSetup

I just checked `runHook` in `setup.sh`, and *Hooks are meant to be Bash arrays is never passed as attributes.

You are right. I should not change them.

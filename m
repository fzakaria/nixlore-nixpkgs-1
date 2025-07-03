From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Thu, 03 Jul 2025 12:07:11 +0000
Message-ID: <422066.rc2182619838@nixpkgs.nixlore.dev>
In-Reply-To: <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev> <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#discussion_r2182619838
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -224,8 +229,14 @@ def test_script(self) -> None:
>                  for line in f"{exc_prefix}: {exc}".splitlines():
>                      self.logger.log_test_error(line)
>  
> +                self.debug.break_on_failure()

the whole break-on-failure logic might be useless afterall:

If the user sets `enableDebugHooks = true;` in the test module, then maybe all fails should break. if the user sets it to `false`, then no fails/breakpoints should trigger at all?

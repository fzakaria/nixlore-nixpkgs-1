From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Fri, 04 Jul 2025 15:27:54 +0000
Message-ID: <422066.rc2185662591@nixpkgs.nixlore.dev>
In-Reply-To: <422066.rc2182619838@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev> <422066.rc2182619838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#discussion_r2185662591
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -224,8 +229,14 @@ def test_script(self) -> None:
>                  for line in f"{exc_prefix}: {exc}".splitlines():
>                      self.logger.log_test_error(line)
>  
> +                self.debug.break_on_failure()

So, I came to the conclusion that this isn't as useful as intended: when having to debug a failure, you already have to edit the config to enable the debugger and rerun. IMHO, that's not much benefit over setting a `breakpoint()` manually.

In fact, this has the benefit that you end up in code you "know" (i.e. your test script) rather than test driver internals (i.e. in one of the methods of the `Machine` class).

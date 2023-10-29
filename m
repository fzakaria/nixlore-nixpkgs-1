From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 11:26:42 +0000
Message-ID: <262839.rc1375418234@nixpkgs.nixlore.dev>
In-Reply-To: <262839.rc1375378456@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.rc1375378456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375418234
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -161,6 +172,12 @@ def join_all(self) -> None:
> [...]
>              for machine in self.machines:
>                  machine.wait_for_shutdown()
> +            self.race_timer.cancel()
> +
> +    def terminate_test(self) -> None:
> +        with rootlog.nested("timeout reached; test termination..."):
> +            for machine in self.machines:
> +                machine.release()

What do you mean exactly by non-termination? The test passes? Termination is done somewhere else (by releasing all the machines too with a different message).

Good point I guess about the `try/except`, I wonder if there's any form of non-catchable exception inside Python but everyone would break down in general.

In any case, I guess we could ensure termination by exiting with exit code 2 (to make it clear it's a timeout-driven exit).

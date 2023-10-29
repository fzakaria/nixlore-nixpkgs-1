From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 16:04:30 +0000
Message-ID: <262839.rc1375465108@nixpkgs.nixlore.dev>
In-Reply-To: <262839.rc1375378456@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.rc1375378456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375465108
X-GitHub-Login: roberth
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

> there's no way we can propagate

Makes sense actually. Usually only languages that exercise tight control over their runtime allow this, examples being Java and Haskell.
(Also pthreads I guess, but unsafely)

Sounds good enough to me then.

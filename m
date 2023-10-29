From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 12:20:39 +0000
Message-ID: <262839.rc1375426890@nixpkgs.nixlore.dev>
In-Reply-To: <262839.rc1375378456@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.rc1375378456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375426890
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

For non-interactive usecase, this is exactly what we want, I would say.
For interactive usecase, well… it was ruled out of scope from the get-go and I would argue that timeout should be disabled in the interactive usecase.

Using `sys.exit` is impossible because there's no way we can propagate the `threading.Timer` exception back to the main thread.

We would need our own way to control error handling and offer a chance to terminate gracefully, I would expect this would require some serious back'n'forth in the code to achieve this, including running the test script on its own thread and having the main thread as a manager.

AFAIK, out of process resources should still be killed in interactive because they are spawned off from a unique hierarchy (the interactive runner).

So… I would argue this is as good as we can go without investing much more time, which I am afraid I won't be able to commit to this in particular.

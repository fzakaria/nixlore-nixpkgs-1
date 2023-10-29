From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 11:45:52 +0000
Message-ID: <262839.rc1375421231@nixpkgs.nixlore.dev>
In-Reply-To: <262839.rc1375378456@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.rc1375378456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375421231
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

(more precisely: I will kill the process and let the kernel do the right thing.)

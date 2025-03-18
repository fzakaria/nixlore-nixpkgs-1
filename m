From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 16:56:20 +0000
Message-ID: <390996.rc2001520318@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.cc3d409adca4@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.cc3d409adca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001520318
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
> @@ -222,6 +233,10 @@ def log_serial(self, message: str, machine: str) -> None:
>  
>          self._eprint(Style.DIM + f"{machine} # {message}" + Style.RESET_ALL)
>  
> +    def log_test_error(self, *args, **kwargs) -> None:  # type: ignore
> +        prefix = Fore.RED + "!!! " + Style.RESET_ALL
> +        self.warning(f"{prefix}{args[0]}", *args[1:], **kwargs)

```suggestion
        # NOTE: using `warning` instead of `error` to ensure it does not exit after printing the first log
        self.warning(f"{prefix}{args[0]}", *args[1:], **kwargs)
```

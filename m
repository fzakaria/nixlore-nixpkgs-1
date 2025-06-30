From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 14:51:51 +0000
Message-ID: <421233.rc2175271725@nixpkgs.nixlore.dev>
In-Reply-To: <421233.patch.e6ea13f4ea9e@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.patch.e6ea13f4ea9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175271725
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -919,17 +849,17 @@ def screenshot(self, filename: str) -> None:
> [...]
> -            if ret.returncode != 0:
> -                raise MachineError("Cannot convert screenshot")
> +            with self._managed_screenshot() as screenshot_path:
> +                ret = subprocess.run(
> +                    f"pnmtopng '{screenshot_path}' > '{filename}'", shell=True
> +                )
> +                if ret.returncode != 0:
> +                    raise MachineError("Cannot convert screenshot")

Can we provide more context into what went wrong? Does `ret` have access to `stdout` and/or `stderr`? At the minimum, we could include the returncode?

```
raise MachineError(f"Converting screenshot returned a non-zero status: {ret.returncode}")
```

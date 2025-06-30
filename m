From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 15:13:00 +0000
Message-ID: <421233.rc2175321570@nixpkgs.nixlore.dev>
In-Reply-To: <421233.patch.e6ea13f4ea9e@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.patch.e6ea13f4ea9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175321570
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -910,6 +833,13 @@ def shell_ready(timeout_secs: int) -> bool:
>              self.log(f"(connecting took {toc - tic:.2f} seconds)")
>              self.connected = True
>  
> +    @contextmanager
> +    def _managed_screenshot(self) -> Generator[str]:

Docstring missing.

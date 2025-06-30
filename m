From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 16:26:00 +0000
Message-ID: <421233.rc2175469132@nixpkgs.nixlore.dev>
In-Reply-To: <421233.rc2175319252@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.rc2175319252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175469132
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -919,17 +849,17 @@ def screenshot(self, filename: str) -> None:
> [...]
>          ):
> -            self.send_monitor_command(f"screendump {tmp}")
> -            ret = subprocess.run(f"pnmtopng '{tmp}' > '{filename}'", shell=True)
> -            os.unlink(tmp)
> -            if ret.returncode != 0:
> -                raise MachineError("Cannot convert screenshot")
> +            with self._managed_screenshot() as screenshot_path:
> +                ret = subprocess.run(

The test driver does generally have timeouts which would keep tesseract from hanging forever unnoticed, and also it never happened before, so let's leave this as is for now.

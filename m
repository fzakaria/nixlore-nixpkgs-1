From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.8.6 -> 0.9.0
Date: Fri, 10 Jan 2025 07:36:39 +0000
Message-ID: <372389.rc1909942621@nixpkgs.nixlore.dev>
In-Reply-To: <372389.rc1909778657@nixpkgs.nixlore.dev>
References: <372389@nixpkgs.nixlore.dev> <372389.rc1909778657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372389#discussion_r1909942621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
> @@ -702,8 +702,7 @@ def wait_for_qmp_event(
>  
>      def get_tty_text(self, tty: str) -> str:
>          status, output = self.execute(
> -            f"fold -w$(stty -F /dev/tty{tty} size | "
> -            f"awk '{{print $2}}') /dev/vcs{tty}"
> +            f"fold -w$(stty -F /dev/tty{tty} size | awk '{{print $2}}') /dev/vcs{tty}"

`ruff` is used to format those python files. As this `ruff` update contains changes in the formatter, this package doesn't build anymore (`ruff` formatting check phase fails).
We need to re-format the source files for the tests to pass.

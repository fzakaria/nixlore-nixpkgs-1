From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 16:52:39 +0000
Message-ID: <390996.rc2001513757@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001513757
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -163,7 +180,34 @@ def test_script(self) -> None:
> [...]
> +                for frame, line in zip(filtered, traceback.format_list(filtered)):
> +                    self.logger.log_test_error(line.rstrip())
> +                    if lineno := frame.lineno:
> +                        self.logger.log_test_error(
> +                            f"    {code[lineno - 1].strip()}",
> +                        )
> +
> +                self.logger.log_test_error("")

```suggestion
                self.logger.log_test_error("") # blank line for readability
```

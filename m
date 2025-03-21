From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Fri, 21 Mar 2025 13:45:32 +0000
Message-ID: <390996.rc2007612679@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2007612679
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -163,7 +180,34 @@ def test_script(self) -> None:
> [...]
> +                exec(self.tests, symbols, None)
> +            except MachineError:
> +                for line in traceback.format_exc().splitlines():
> +                    self.logger.log_test_error(line)
> +                sys.exit(1)
> +            except RequestedAssertionFailed:
> +                exc_type, exc, tb = sys.exc_info()
> +                filtered = [

```suggestion
                # We manually print the stack frames, keeping only the ones from the test script
                # (note: because the script is not a real file, the frame filename is `<string>`)
                filtered = [
```

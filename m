From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Sat, 15 Mar 2025 13:04:29 +0000
Message-ID: <389585.rc1996849716@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1996849716
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,282 @@
> [...]
> +        if not self.systems:
> +            self.systems = [self.get_nix_system()]
> +        print(f"VSCode version: {self.target_vscode_version}")
> +        print(f"Extension Marketplace ID: {self.extension_marketplace_id}")
> +
> +    def execute_command(
> +        self, command: str, capture_output: bool = True, exit_on_error: bool = True
> +    ) -> str:

Nice to have: This return type should be `str | False`, but I think it needs work. I think that if there's an exception, the exception should be immediately raised.

Something like this:

```python
def execute_command(
    self, command: str, capture_output: bool = True, exit_on_error: bool = True
) -> str:
    """
    Executes a shell command and returns its output.
    Raises an error if the command fails.
    """
    return subprocess.run(
        command,
        shell=True,
        check=True,
        capture_output=capture_output,
        text=True,
    ).stdout.strip()
```

(`exit_on_error` should be handled differently)

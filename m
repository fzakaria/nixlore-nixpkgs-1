From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 11:25:31 +0000
Message-ID: <389585.rc1998530487@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998530487
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +        """
> +        return subprocess.run(
> +            command,
> +            shell=True,
> +            check=True,
> +            capture_output=True,
> +            text=True,
> +        ).stdout.strip()

I would prefer directly providing `argv` lists… Would require updating each call site, ofc.
```suggestion
    def execute_command(self, commandline: list[str], env: dict[str, str]) -> str:
        """
        Executes a shell command and returns its output.
        Raises an error if the command fails.
        """
        return subprocess.run(
            commandline,
            check=True,
            capture_output=True,
            text=True,
            env=env,
        ).stdout.strip()
```
(using `dict[str, str]` is good enough)

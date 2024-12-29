From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sun, 29 Dec 2024 02:36:01 +0000
Message-ID: <368726.rc1899051245@nixpkgs.nixlore.dev>
In-Reply-To: <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.patch.f4d4b224a966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1899051245
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,205 @@
> [...]
> +
> +    ```nix
> +    { pkgs, ... }: {
> +      environment.systemPackages = [ pkgs.ghostty.terminfo ];
> +
> +      programs.bash = {
> +        interactiveShellInit = ''
> +          builtin source ${pkgs.ghostty.shell_integration}/bash/ghostty.bash

Likely still want to wrap the example in a test on TERM since the integration normally only runs after checking `GHOSTTY_RESOURCES_DIR` exists.

```bash
if [[ "$TERM" == "xterm-ghostty" ]]; then
...
fi
```

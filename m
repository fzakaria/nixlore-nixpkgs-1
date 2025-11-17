From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 17 Nov 2025 18:16:30 +0000
Message-ID: <412668.rc2535085265@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2167349924@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2167349924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2535085265
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +              };
> +            };
> +            endpoints = {
> +              custom = [
> +                {
> +                  name = "OpenRouter";
> +                  # Note that the following $ should be escaped with a backslash, not '''
> +                  apiKey = "''${OPENROUTER_KEY}";

For single line strings (which is in the example code you comment on) escaping works differently than with multiline strings (what you tested with). Here a single line makes sense which needs a `\` before the `$` to escape it:

Example:
```console
~ ❯ nix repl -f '<nixpkgs>'
Lix 2.93.3
Type :? for help.
Loading installable ''...
Added 25111 variables.
nix-repl> :b pkgs.writeText "debug" "\${OPENROUTER_KEY}"  

This derivation produced the following outputs:
  out -> /nix/store/djq78kaks6hkk316kdssxl3jb3yqnq6c-debug

nix-repl> :sh pkgs.writeText "debug" "\${OPENROUTER_KEY}"

[nix-shell:~]$ cat $out
${OPENROUTER_KEY}
[nix-shell:~]$ 
```

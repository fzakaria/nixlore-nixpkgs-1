From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Mon, 09 Jun 2025 00:35:10 +0000
Message-ID: <414584.rc2134871984@nixpkgs.nixlore.dev>
In-Reply-To: <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2134871984
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  };
> +
> +  # Build the Quint CLI from source
> +  quintCLI = buildNpmPackage {
> +    name = "quint";
> +
> +    nativeBuildInputs = [
> +      pkgs.nodejs_20

it doesn't work without pkgs, is there something else I should use? Or do you mean that I should use a pinned version of nixpkgs?

```
error:
       … while evaluating a branch condition
         at /home/gabriela/projects/nixpkgs/lib/customisation.nix:305:5:
          304|     in
          305|     if missingArgs == { } then
             |     ^
          306|       makeOverridable f allArgs

       … while calling the 'removeAttrs' builtin
         at /home/gabriela/projects/nixpkgs/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'nodejs_20'
       at /home/gabriela/projects/nixpkgs/pkgs/by-name/qu/quint/package.nix:31:7:
           30|     nativeBuildInputs = [
           31|       nodejs_20
             |       ^
           32|     ];
```

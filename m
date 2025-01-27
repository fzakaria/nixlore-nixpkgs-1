From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:18:55 +0000
Message-ID: <376299.rc1929995271@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929995271
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      preInstall ? "",
> +      installFlags ? [ ],
> +      ...
> +    }@args:
> +    let
> +      args' = builtins.removeAttrs args [
> +        "hash"
> +        "pname"

```suggestion
        "pname"
        "version"
        "workspaces"
        "preInstall"
        "installFlags"
```
Lets take out all known arguments specific to this function and already handled. We don't need them to be passed to `mkDerivation`

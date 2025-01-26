From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 10:20:28 +0000
Message-ID: <370444.rc1929712413@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929712413
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +      fileModule = lib.mkOption {
> +        type = lib.types.deferredModule;
> +        internal = true;
> +        description = ''
> +          A module to be imported in every vars.files.<name> submodule.
> +          Used by backends to define the `path` attribute.
> +
> +          Takes the file as an arument and returns maybe an attrset with should at least contain the `path` attribute.

nit:

```suggestion
          Takes the file as an argument and returns maybe an attrset with should at least contain the `path` attribute.
```

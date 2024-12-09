From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Mon, 09 Dec 2024 08:29:53 +0000
Message-ID: <349537.rc1875564916@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1874770190@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1874770190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1875564916
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -247,192 +254,311 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            {
> +              SYS_ADMIN = true;
> +            {
> +          '';
> +        };

A practical benefit of modeling it that way is that you can override the capabilities using the module system.

It is also conceptually simpler, because you don't have to make users bend to the quirks of an `listOf str`-typed CLI. That's just not a good data model. I shouldn't be able to express this, because it has no clear meaning:

```
capAdd.SYS_ADMIN = false;
capDrop.SYS_ADMIN = false;
```

> Various declarative wrappers over Docker/podman (Ansible, docker-compose etc) also use separate cap_add and cap_drop options

Arion - a declarative docker-compose wrapper - does not, and I've given that as an example.
I haven't heard of another wrapper; would like to know more.

Apologies if I come across a bit sour. GitHub marked my earlier comment as outdated, so I'll blame them for cutting the [conversation](https://github.com/NixOS/nixpkgs/pull/349537/files#diff-356b377080b6689db2cc419c736399adb0725b0a2c98da1900b30085e877ccb7) short :)
I'd be happy to propose a refactor.

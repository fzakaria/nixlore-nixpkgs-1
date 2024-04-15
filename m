From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Mon, 15 Apr 2024 16:17:35 +0000
Message-ID: <296686.rc1566052683@nixpkgs.nixlore.dev>
In-Reply-To: <296686.patch.d6c7fa914e08@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.patch.d6c7fa914e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1566052683
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grocy/default.nix b/pkgs/servers/grocy/default.nix
> @@ -1,40 +1,62 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    yarn
> +    prefetch-yarn-deps
> +  ];
> +
> +  composerStrictValidation = false;

It should be documented why we are disabling strict validation.
I've ran `composer validate` manually and it yields this,
```
./composer.json is valid for simple usage with Composer but has
strict errors that make it unable to be published as a package
See https://getcomposer.org/doc/04-schema.md for details on the schema
# Publish errors
- name : The property name is required
- description : The property description is required
# General warnings
- No license specified, it is recommended to do so. For closed-source software you may use "proprietary" as license.
```
so a short comment saying something like "Upstream does not include all required fields for publication in their compose.json" would help someone reading the code understand why this is necessary.

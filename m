From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 03 Feb 2025 22:08:40 +0000
Message-ID: <372170.rc1940130287@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.1f4e47626931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1940130287
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -0,0 +1,91 @@
> [...]
> +    imports = [ nixpkgs.modules.services.foo ];
> +    foo.settings = {
> +      # ...
> +    };
> +  };
> +}
> +```
> +

```suggestion

## Configuration files {#modular-service-configuration-files}

If the service needs to create a configuration file (or multiple configuration files) for the program being run, it should follow NixOS/RFCs#42 in the following way.

* The generated configuration files should be made available under the attribute paths of the form `settingsFiles.<filename>`
* If there is a single configuration file, or there is a clear main configuration file, the options responsible for its entries should be placed under attribute paths of the form `settings.<setting>`, or the file should be treated the same as auxiliary configuration files.
* The options responsible for the entries of auxiliary files (and the main configuration file, if the module maintainer chooses so) should be places under attribute paths of the form `settingsGroups.<filename>.<setting>`
* The module should define the list of the configuration files it expects to generate (if any); open-ended `attrsOf` for `settingsFiles` or `settingsGroups` should not be used.

```

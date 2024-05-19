From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Sun, 19 May 2024 12:46:42 +0000
Message-ID: <312231.rc1606025060@nixpkgs.nixlore.dev>
In-Reply-To: <312231.patch.bd92bef332af@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev> <312231.patch.bd92bef332af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#discussion_r1606025060
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix b/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix
> @@ -0,0 +1,168 @@
> [...]
> +              };
> +            };
> +          }
> +        ];
> +      }
> +    );
> +
> +  buildComposerWithPluginOverride =

The code below looks very similar to `build-composer-project.nix`, can't we take that and add the `composer.json` generation stuff from above and combine it? Then we'd have something like `build-composer-project.nix` with the option to add a plugin if desired. Might save a bit on code duplication.

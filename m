From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 29 Nov 2024 00:42:13 +0000
Message-ID: <287852.rc1862790021@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1862790021
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,191 @@
> [...]
> +- `extraPaths` adds additional binaries to the runtime PATH environment variable (without adding their libraries, as well).
> +  Defaults to `[]` and is concatenated with `defaultBins` and `binPackages` from the used factor-lang package.
> +  Use `factor-minimal` to minimize the closure of runtime libraries.
> +- `deployScriptText` is the actual deploy Factor file that is executed to deploy the application.
> +  You can change it if you need to perform additional computation during deployment.
> +- `factor-lang` overrides the Factor package to use to deploy this application, which also affects the default library bindings and programs in the runtime PATH.
> +  It defaults to `factor-lang` when `enableUI` is turned on and `factor-no-gui` when it is turned off.
> +  Applications that use only Factor libraries without external bindings or programs may set this to `factor-minimal` or `factor-minimal-gui`.

It's not a hard rule for me personally, because documenting all that is already great in itself, but we *do* have a rule for using [definition lists for function arguments](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#function-arguments) -- that will help migrating whatever is done to different formats programmatically.

Sorry for picking things piecemeal. I'm out again, I primarily just monitor how the redirects system is being picked up and whether it produces excess friction.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 07 Mar 2025 17:42:31 +0000
Message-ID: <372170.rc1985454040@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1930656343@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1930656343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1985454040
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -0,0 +1,91 @@
> [...]
> +
> +So note that the default value of `system.services.<name>` is not a complete service. It requires that the user provide a value, and this is typically done by importing a module. For example:
> +
> +
> +```nix
> +{
> +  system.services.httpd = {
> +    imports = [ nixpkgs.modules.services.foo ];

It also makes sense for a broadly defined _package_, which has Nix-specific behaviors like `outPath`, as well as attributes like `tests` and `services` that are about _using_ the outputs.

I can not make the introduction of ngipkgs-style applications a prerequisite for this PR, but we could change our conventions away from `passthru`, into applications when such a change materializes.

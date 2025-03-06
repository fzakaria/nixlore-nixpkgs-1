From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Thu, 06 Mar 2025 00:11:20 +0000
Message-ID: <372170.rc1982362275@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1930656343@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1930656343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1982362275
X-GitHub-Login: fricklerhandwerk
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

That would only make sense if we finally invert the relationship between derivations and attribute sets: Currently derivations have attrs attached, but an *application* (package) actually has service modules and derivations attached. See https://github.com/ngi-nix/ngipkgs/pull/507 for an explicit implementation of that notion (where we call applications "projects", but that will likely change).

Yes, it's not strictly required to make sense, but it would help a lot.

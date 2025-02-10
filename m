From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 10 Feb 2025 19:30:43 +0000
Message-ID: <372170.rc1949759790@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1940130287@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1940130287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1949759790
X-GitHub-Login: infinisil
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

I discussed this with @roberth in person a bit more in-depth, here's the take-away:

There should be a documented convention that generated files should be put in their own option, for the purpose of being able to override it, but:
- This would not be a modular-services specific convention, but rather a general module system convention, and so we should put that in [this manual section](https://nixos.org/manual/nixos/stable/#sec-settings-options), and refer to it in the modular service docs.
- The convention does not need to go beyond "a `settingsFile` option should be defined as the file generated from `settings`". It's unclear what would be the concrete benefits of standardizing on `settingsFiles` or `settingsGroups`.
- Such a convention is not urgent and orthogonal to this PR, it could've been written before this PR and it can be written after it. So we shouldn't block on this.

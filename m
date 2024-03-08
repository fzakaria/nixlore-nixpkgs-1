From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Fri, 08 Mar 2024 18:06:14 +0000
Message-ID: <292993.rc1518079670@nixpkgs.nixlore.dev>
In-Reply-To: <292993.patch.01444957bad7@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.patch.01444957bad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518079670
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    argsWithDefaults = args // {
> +      # default values are not collected in @args, so we need to list them explicitly
> +      inherit enableSystemd gssSupport pythonSupport;
> +
> +      stdenv = stdenv';
> +    };
> +    builder = import ./autotools.nix argsWithDefaults;

I don't really like splitting things off here:
* now the derivation is effectively scattered across two files I have to switch back and forth between.
* we're passing random args into the other file without any validation which seems like a source for hard-to-spot mistakes.

Do you already have a meson-based build lying around somewhere? How much diff is it actually? To be frank, I'm not convinced that all of the stuff you currently have in autotools.nix is actually specific to autotools.

From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 07:32:37 +0000
Message-ID: <411958.rc2174417107@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2174363188@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2174363188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2174417107
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/18.nix b/pkgs/servers/sql/postgresql/18.nix
> @@ -0,0 +1,15 @@
> +{ self, ... }@args:
> +self.lib.warn "PostgreSQL 18 is currently in beta" (

Hopefully that works, I generalized it to work with any beta/rc versions.

[`10f8126` (#411958)](https://github.com/NixOS/nixpkgs/pull/411958/commits/10f8126b5dd484359e1451da8415b9d7553a284f)

While working on that, I found some odd code and corrected it:

[`2aa5373` (#411958)](https://github.com/NixOS/nixpkgs/pull/411958/commits/2aa53734a4a224dd1370228d22e33417fbc14b04)

My logic is that it's always best to use the final package binary to perform checks. Who knows if JIT/extensions can affect the config checking behavior? It's better not to risk that.

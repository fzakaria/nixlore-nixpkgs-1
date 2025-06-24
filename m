From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Tue, 24 Jun 2025 00:01:40 +0000
Message-ID: <416840.rc2162712095@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2162389656@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2162389656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2162712095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -604,6 +516,152 @@ in
> [...]
> +                  str
> +                  (listOf str)
> +                ]);
> +              default = [
> +                "$myhostname"
> +                "localhost.$mydomain"
> +                "localhost"
> +              ];

Because it lets NixOS users set up Postfix without consulting the upstream documentation as much.
I'm happy to add myself as a Postfix maintainer (or am I already?) and check changes of default configuration values on every update. Those shouldn't occur often anyway.

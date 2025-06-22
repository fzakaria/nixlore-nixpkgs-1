From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Sun, 22 Jun 2025 09:48:27 +0000
Message-ID: <418136.rc2160282785@nixpkgs.nixlore.dev>
In-Reply-To: <418136.rc2160282385@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev> <418136.rc2160282385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#discussion_r2160282785
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -673,114 +686,242 @@ in
> [...]
> +            assertion = addr != null;
> +            message = "addr must be specified in each listenAddresses entry";
> +          }
> +        );
> +    })
> +
> +    (lib.mkIf cfg.generateHostKeys {
> +

Good shout. I'll squash that into my commit rather than creating a separate commit.

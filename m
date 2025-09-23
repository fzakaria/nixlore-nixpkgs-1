From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:18:48 +0000
Message-ID: <388939.rc2373117963@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373117963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postal.nix b/nixos/tests/postal.nix
> @@ -0,0 +1,94 @@
> [...]
> +        inherit (lib) mkIf mkForce;
> +
> +        envFile = pkgs.writeText "env-file" ''
> +          RAILS_SECRET_KEY=00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
> +          SMTP_PASSWORD=password
> +        '';
> +
> +        signingKey = pkgs.writeText "signingKey" ''

Can we reuse the acme snake oil signing key? Also it would be nice to have the command to generate this as a comment

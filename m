From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 02 Jul 2025 16:03:14 +0000
Message-ID: <416148.rc2180445134@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2179923750@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2179923750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2180445134
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nodes.machine = {
> +    environment.etc."nixos/secrets/pangolin.env".text = ''
> +      USERS_SERVERADMIN_PASSWORD=Password123!
> +    '';
> +    services.pangolin = {
> +      enable = true;
> +      baseDomain = "nixos.org";
> +      letsEncryptEmail = "example@nixos.org";

Can we use `example.test`? The `.test` TLD is supposed to be used for, well, tests.

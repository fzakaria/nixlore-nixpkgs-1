From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 11:32:25 +0000
Message-ID: <388939.rc2375483128@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373117963@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373117963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2375483128
X-GitHub-Login: MatthieuBarthel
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

Thanks a lot for taking time on this and for the great feedbacks, I replaced my key with this one  `nixos/tests/common/acme/server/acme.test.key.pem`

From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 12:03:16 +0000
Message-ID: <388939.rc2375555682@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373148040@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373148040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2375555682
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +              description = "The default bind address for the worker health server to listen on";
> +            };
> +          };
> +
> +          main_db = {
> +            host = mkOption {
> +              type = types.str;
> +              default = "localhost";

There is no such option unfortunately: https://github.com/postalserver/postal/blob/main/doc/config/yaml.yml
Postal itself only binds its services to TCP ports only: https://github.com/postalserver/postal/blob/main/config/puma.rb

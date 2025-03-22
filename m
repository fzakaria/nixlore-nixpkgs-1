From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 22 Mar 2025 16:42:51 +0000
Message-ID: <388939.rc2008811045@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2007488612@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2007488612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2008811045
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,530 @@
> [...]
> +              type = types.port;
> +              default = 5000;
> +              description = "The default port the web server should listen on unless overriden by the PORT environment variable";
> +            };
> +
> +            default_bind_address = mkOption {
> +              type = types.str;
> +              default = "127.0.0.1";

It seems postal's [puma config](https://github.com/postalserver/postal/blob/main/config/puma.rb) does not allow to use a socket. I could patch this file in the derivation, and add an option for people who prefer to use port binding instead of the socket. Or maybe we can keep the port for the moment and I'll report/PR upstream to have a proper way to implement the socket option?

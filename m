From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Wed, 09 Oct 2024 20:42:01 +0000
Message-ID: <347579.rc1794199803@nixpkgs.nixlore.dev>
In-Reply-To: <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1794199803
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
> @@ -0,0 +1,143 @@
> [...]
> +          };
> +        };
> +        systemd.services.nginx.serviceConfig.ReadOnlyPaths = [ certFile keyFile ];
> +        systemd.services.tailscale-cert = {
> +          requiredBy = [ "nginx.service" ];
> +          before = [ "nginx.service" ];
> +          serviceConfig.ExecStartPost = ''
> +            ${pkgs.coreutils}/bin/chown ${nginxUser}:${nginxGroup} ${certFile} ${keyFile}

I think we shouldn't need this chown if we would pass in the certs file and key via LoadCredentials?

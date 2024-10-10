From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Thu, 10 Oct 2024 11:29:27 +0000
Message-ID: <347579.rc1795249237@nixpkgs.nixlore.dev>
In-Reply-To: <347579.rc1794199803@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.rc1794199803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1795249237
X-GitHub-Login: asymmetric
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

`LoadCredential` seems pretty cool, but I don't know how to then pass `$CREDENTIALS_DIRECTORY/cert` to `sslCertificate`, because it expects a path. I guess I could use `extraConfig` instead, but is it worth it? 

What's the benefit of using `LoadCredential`, besides looking cleaner?

From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Thu, 10 Oct 2024 11:31:25 +0000
Message-ID: <347579.rc1795251675@nixpkgs.nixlore.dev>
In-Reply-To: <347579.rc1794199803@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.rc1794199803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1795251675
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

This is how far I've gotten:

```nix
    (lib.mkIf cfg.configureNginx ({
      services.nginx = {
        enable = lib.mkDefault true;

        virtualHosts."${cfg.domain}" = {
          sslCertificate = "$CREDENTIALS_DIRECTORY/cert";
          sslCertificateKey = "$CREDENTIALS_DIRECTORY/key";
        };
      };
      systemd.services.nginx.serviceConfig.LoadCredential = [
        "cert:/var/lib/${cfg.dataDir}/${cfg.certFile}"
        "key:/var/lib/${cfg.dataDir}/${cfg.keyFile}"
      ];
      systemd.services.tailscale-cert = {
        requiredBy = [ "nginx.service" ];
        before = [ "nginx.service" ];
      };
    }
```

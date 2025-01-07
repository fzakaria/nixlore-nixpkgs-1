From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 09:41:00 +0000
Message-ID: <371075.rc1905175612@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1905175612
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.md b/nixos/modules/services/networking/doh-server.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +```nix
> +services.doh-server = {
> +  enable = true;
> +  settings = {
> +    listen = [ ":443" ];
> +    upstream = [ "udp:1.1.1.1:53" ];
> +    cert = "/path/to/cert.crt";

An example with certs from `security.acme` would be useful.
Something like this should work with cloudflare + DNS-01 validation (didn't test)
```nix
let
  domain = "mydomain.com";
  sslCertDir = config.security.acme.certs.${domain}.directory;
in
{
  security.acme.certs.${domain} = {
    dnsProvider = "cloudflare";
    environmentFile = "/var/lib/secrets/certs.secret";
  };

  services.doh-server = {
    enable = true;
    settings = {
      listen = [ ":443" ];
      upstream = [ "udp:1.1.1.1:53" ];
      cert = "${sslCertDir}/cert.pem";
      key = "${sslCertDir}/key.pem";
    };
  };

  systemd.services.doh-server = {
    requiredBy = [ "acme-${domain}.service" ];
    before = ["acme-${domain}.service" ];
    serviceConfig.SupplementaryGroups = [ "acme" ];
  };
}
```

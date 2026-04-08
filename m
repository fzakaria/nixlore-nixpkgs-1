From: "yushisora" <yushisora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju NixOS module should support ACME
Date: Wed, 08 Apr 2026 08:40:47 +0000
Message-ID: <353554.c4204954685@nixpkgs.nixlore.dev>
In-Reply-To: <353554@nixpkgs.nixlore.dev>
References: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554#issuecomment-4204954685
X-GitHub-Login: yushisora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have stumbled across this issue when trying to setup soju. I found this [example](https://codeberg.org/azahi/nixos-examples/src/branch/master/soju/default.nix) from azahi, one of the maintainers of soju, that shows how to solve this issue.

The systemd service's `LoadCredential` can be used to pass the cert and key to soju service
```nix
systemd.services.soju.serviceConfig = {
  LoadCredential = with config.security.acme.certs."<name>"; [
    "cert.pem:${directory}/fullchain.pem"
    "key.pem:${directory}/key.pem"
  ];
};
```
and then reference those credentials in the soju service
```nix
services.soju = {
  tlsCertificate = "/run/credentials/soju.service/cert.pem";
  tlsCertificateKey = "/run/credentials/soju.service/key.pem";
};
```

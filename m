From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to configure additional trusted Certificates for Keycloak
Date: Sat, 27 Jul 2024 20:58:32 +0000
Message-ID: <330505.c2254252742@nixpkgs.nixlore.dev>
In-Reply-To: <330505@nixpkgs.nixlore.dev>
References: <330505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330505#issuecomment-2254252742
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AH, I just figured this out, and I was looking in the wrong place.

I can use the truststore-paths option and it'll pick up things correctly. Sorry for the pings!
```nix
  services.keycloak = {
    package = pkgs.unstable.keycloak; # latest upstream stable keycloak
    enable = true;
    sslCertificate = "/etc/ssl/certs/${config.networking.hostName}.${config.networking.domain}.crt";
    sslCertificateKey = "/etc/ssl/private/${config.networking.hostName}.${config.networking.domain}.key";
    settings = {
      proxy = "reencrypt";
      hostname = "keycloak.light.kow.is";
      # oh maybe this will work.
      truststore-paths = "/etc/ssl/certs/dark.kow.is.ca.pem"; # <<--
    };
```

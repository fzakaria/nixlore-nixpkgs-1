From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: Implemented configuration verification
Date: Wed, 22 Jan 2025 16:12:24 +0000
Message-ID: <322035.c2607665883@nixpkgs.nixlore.dev>
In-Reply-To: <322035@nixpkgs.nixlore.dev>
References: <322035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322035#issuecomment-2607665883
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also break when setting path for tls config like

```nix
{
  services.nats.settings.tls = let 
    certDir = config.security.acme.certs."nats.example.tld".directory;
  in {
    cert_file = "${certDir}/cert.pem";
    key_file = "${certDir}/key.pem";
  };
}
```

result during build to the following error :
```
$> nix build --print-build-logs .#'nixosConfigurations.host42.config.system.build.toplevel'
validate-nats-conf> nats-server: /nix/store/waryqcg992bjz746xbb0wirr5niq2myg-nats.conf:62:6: error parsing X509 certificate/key pair: open /var/lib/acme/nats.example.tld/cert.pem: no such file or directory
validate-nats-conf> /nix/store/waryqcg992bjz746xbb0wirr5niq2myg-nats.conf:78:4: error parsing X509 certificate/key pair: open /var/lib/acme/nats.example.tld/cert.pem: no such file or directory
error: build of '/nix/store/bc1mdh5ky4fpvl5iyzgg6jqd7yk3dbxs-validate-nats-conf.drv' on 'ssh-ng://builder@linux-builder' failed: builder for '/nix/store/bc1mdh5ky4fpvl5iyzgg6jqd7yk3dbxs-validate-nats-conf.drv' failed with exit code 1;
       last 3 log lines:
       > nats-server: /nix/store/waryqcg992bjz746xbb0wirr5niq2myg-nats.conf:62:6: error parsing X509 certificate/key pair: open /var/lib/acme/nats.example.tld/cert.pem: no such file or directory
       > /nix/store/waryqcg992bjz746xbb0wirr5niq2myg-nats.conf:78:4: error parsing X509 certificate/key pair: open /var/lib/acme/nats.example.tld/cert.pem: no such file or directory
       >
       For full logs, run 'nix-store -l /nix/store/bc1mdh5ky4fpvl5iyzgg6jqd7yk3dbxs-validate-nats-conf.drv'.
perl> created 183 symlinks in user environment
error: builder for '/nix/store/bc1mdh5ky4fpvl5iyzgg6jqd7yk3dbxs-validate-nats-conf.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ra79qwbppcmp1pygyjhzjnx9yqsilwmi-unit-nats.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/40zir33qc33h5ypgb0rrfvvvi5h2n73i-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gazyxg7mi9h3xb7b8yr6s1n2kfdx7czx-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21fa0j8lhxnzkyw8vx33svwd232z8fk2-nixos-system-host42-24.11.20250120.ae584d9.drv' failed to build
```

which should be expected, as the acme certificate would only exists after retrieving the certificates, which wont happen at build time.

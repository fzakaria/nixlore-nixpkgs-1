From: "giner" <giner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchCargoTarball` fails with MITM proxy
Date: Fri, 29 Aug 2025 06:07:16 +0000
Message-ID: <304483.c3235836943@nixpkgs.nixlore.dev>
In-Reply-To: <304483@nixpkgs.nixlore.dev>
References: <304483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304483#issuecomment-3235836943
X-GitHub-Login: giner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two hackish workarounds which worked for me:
```nix
somerustpkg = somerustpkg.overrideAttrs (oldAttrs: {
  cargoDeps = oldAttrs.cargoDeps.overrideAttrs (oldAttrs: {
    buildPhase = builtins.replaceStrings
      [ "/etc/ssl/certs/ca-bundle.crt\n" ]
      [ "/etc/ssl/certs/ca-bundle.crt\nunset CARGO_HTTP_CAINFO NIX_SSL_CERT_FILE SSL_CERT_FILE\n" ]  # This is a workaround for Cargo to work behind MITM proxy, see https://github.com/NixOS/nixpkgs/issues/304483
      (oldAttrs.buildPhase or "");
  });
});
```
or
```nix
somerustpkg = somerustpkg.overrideAttrs (oldAttrs: {
  cargoDeps = oldAttrs.cargoDeps.overrideAttrs (oldAttrs: {
    buildPhase = builtins.replaceStrings
      [ "/etc/ssl/certs/ca-bundle.crt\n" ]
      [ "/etc/ssl/certs/ca-bundle.crt\nexport CARGO_HTTP_CAINFO=/etc/ssl/certs/ca-certificates.crt\n" ]  # This is a workaround for Cargo to work behind MITM proxy, see https://github.com/NixOS/nixpkgs/issues/304483
      (oldAttrs.buildPhase or "");
  });
});

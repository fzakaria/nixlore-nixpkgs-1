From: "zerfix" <zerfix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns (trust-dns) should be built with `dns-over-rustls` and `dns-over-https-rustls` features enabled
Date: Sat, 28 Mar 2026 16:29:10 +0000
Message-ID: <358831.c4148378062@nixpkgs.nixlore.dev>
In-Reply-To: <358831@nixpkgs.nixlore.dev>
References: <358831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358831#issuecomment-4148378062
X-GitHub-Login: zerfix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also wondering why hickory did not work according to the example configuration files.
In the end i ended up patching it up like this:
```nix
services.hickory-dns.package = pkgs.hickory-dns.overrideAttrs (old: {
  #cargoBuildFlags = (old.cargoBuildFlags or []) ++ [ "--all-features" ]; # build test fails by this method
  cargoBuildFeatures = (old.cargoBuildFeatures or []) ++ [
    "backtrace"
    "recursor"
    "resolver"
    "sqlite"
    "blocklist"
    "toml"
    "metrics"
    "tls-ring"
    "https-ring"
    "quic-ring"
    "h3-ring"
    "dnssec-ring"
    "rustls-platform-verifier"
  ];
});
```

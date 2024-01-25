From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl does not use the system CA store on darwin
Date: Thu, 25 Jan 2024 16:23:11 +0000
Message-ID: <283793.c1910546329@nixpkgs.nixlore.dev>
In-Reply-To: <283793@nixpkgs.nixlore.dev>
References: <283793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283793#issuecomment-1910546329
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems like homebrew bootstraps the openssl certs at install time (exporting them from the system CA store). That's definitively not something we can (or should) do though, so maybe this isn't really actionable.

I'm working around this (when `stdenv.isDarwin`) with a shellHook:
```bash
ca_path=$(mktemp -t cert-XXXXXXXXXX.pem)
security find-certificate -a -p /System/Library/Keychains/SystemRootCertificates.keychain > "$ca_path"
security find-certificate -a -p /Library/Keychains/System.keychain >> "$ca_path"
export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-"$ca_path"}"
```

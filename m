From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Mon, 30 Jun 2025 19:07:07 +0000
Message-ID: <420978.c3020393211@nixpkgs.nixlore.dev>
In-Reply-To: <420978@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#issuecomment-3020393211
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of other changes, I'd put a bit of shell code in the derivation itself that checks at fetch time if `outputHash` and `SSL_CERT_FILE` form a dangerous combination:

`builder.sh`:
```bash
if ! [ -f "$SSL_CERT_FILE" ]; then
  for prefetchHash in '' $prefetchHashes; do
    if [ "$outputHash" == "$prefetchHash" ]; then
      echo "error: Refusing non-SSL-protected prefetch."
      exit 1
    fi
  done
  curl+=(--insecure)
fi
```
`default.nix`:
```nix
prefetchHashes = [ lib.fakeHash lib.fakeSha256 lib.fakeSha512 ];
```

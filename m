From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport 402324 to release 24.11] starship: 1.21.1 -> 1.22.1
Date: Tue, 29 Apr 2025 08:01:43 +0000
Message-ID: <402347.c2837863068@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347#issuecomment-2837863068
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR: cargoHash or cargoSha256 is out of date

Cargo.lock is not the same in /build/starship-1.22.1-vendor

To fix the issue:
1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the "got: sha256-..." value back into the cargoHash field
   You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
```

---

Q: Do we really need to backport all of this, if we can't backport the latest version anyway? It should be enough to backport the first commit with the version bump, because all the refactors and cleanups etc. are not relevant anymore, if we don't backport any new versions from now on. Since 25.05 is close, this should be alright?

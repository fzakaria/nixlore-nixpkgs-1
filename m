From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Fri, 16 Aug 2024 19:05:58 +0000
Message-ID: <334854.rc1720229477@nixpkgs.nixlore.dev>
In-Reply-To: <334854.rc1720046595@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.rc1720046595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1720229477
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/cargo-lock.patch b/pkgs/by-name/re/rerun/cargo-lock.patch

Apparently not? Ofborg says:

```
       >
       > Cargo.lock is not the same in /build/rerun-0.17.0-vendor.tar.gz
       >
       > To fix the issue:
       > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the cargoHash field
       >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
```

https://github.com/NixOS/nixpkgs/pull/334854/checks?check_run_id=28868560235

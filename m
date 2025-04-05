From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pay-respects: 0.6.14 -> 0.7.0
Date: Sat, 05 Apr 2025 22:24:54 +0000
Message-ID: <396405.c2781115927@nixpkgs.nixlore.dev>
In-Reply-To: <396405@nixpkgs.nixlore.dev>
References: <396405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396405#issuecomment-2781115927
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream rewrote the tag.
```console
error: hash mismatch in fixed-output derivation '/nix/store/a30qa5g9vp9hpr59yn5snmam43as33h7-source.drv':
         specified: sha256-fNQBPlUKPG1yX65AAJrZbGz3KPe5kJx1xrcFMl9OspQ=
            got:    sha256-xuZkZXVEXSmRGp1huVpqvjrP5kllq3fGg1Mg7wuyE3E=
```
Looks like the only change is the removal of a Rust debug macro in one of the crates.
```diff
diff --recursive 1/Cargo.lock 2/Cargo.lock
512c512
< version = "0.1.9"
---
> version = "0.1.10"
diff --recursive 1/module-request-ai/Cargo.toml 2/module-request-ai/Cargo.toml
3c3
< version = "0.1.9"
---
> version = "0.1.10"
diff --recursive 1/module-request-ai/src/main.rs 2/module-request-ai/src/main.rs
28d27
<       eprintln!("mode: {:?}", mode);

```

From: "peanutbother" <peanutbother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: surrealdb-migrations
Date: Sat, 01 Jun 2024 06:59:25 +0000
Message-ID: <304543.c2143331795@nixpkgs.nixlore.dev>
In-Reply-To: <304543@nixpkgs.nixlore.dev>
References: <304543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304543#issuecomment-2143331795
X-GitHub-Login: peanutbother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is happening.
also tried various scenarios where I put apple sdk  into `buildInputs` and `nativeBuildInputs`.
it seems the derivation does not use build inputs or discards them, at least for `buildInputs` the derivation is missing `SystemConfiguration` here: https://github.com/NixOS/nixpkgs/blob/ba8358bb9716f9a4d5844aaa9341f3894499ee7d/pkgs/development/tools/database/surrealdb-migrations/default.nix#L30


 ### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5.1(23F79)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

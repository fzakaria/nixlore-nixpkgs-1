From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 28 Oct 2025 22:10:08 +0000
Message-ID: <420575.rc2471195595@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.538a47adf03c@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.538a47adf03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2471195595
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -314,6 +314,9 @@
>  
>  - `meta.mainProgram`: Changing this `meta` entry can lead to a package rebuild due to being used to determine the `NIX_MAIN_PROGRAM` environment variable.
>  
> +-  mkDerivation populates a `nixMeta` field containing the following `meta` fields if present: `mainProgram`, `license`, `vendor`, `identifiers`.

```suggestion
-  mkDerivation populates a `nixMeta` field  on the derivation containing the following `meta` fields if present: `mainProgram`, `license`, `vendor`, `identifiers`.
```

Probably good to mention that `nixMeta` will exist as part of the derivation (and all that entails -- e.g., visible to the build environment, etc.).

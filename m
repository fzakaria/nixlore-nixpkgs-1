From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 28 Oct 2025 22:07:46 +0000
Message-ID: <420575.rc2471191054@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.538a47adf03c@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.538a47adf03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2471191054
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
> +   `nixMeta` is a JSON array if `__structuredAttrs` is true otherwise it's present as a JSON string.

```suggestion
   `nixMeta` is flat attribute set if `__structuredAttrs` is true otherwise it's  a JSON string of the same.
```

`nixMeta` is produced by `filterAttrs`, so it's gotta be an attribute set, right?

Also doesn't make sense to describe it in terms of JSON when `__structuredAttrs` is enabled, since flat attribute sets are made into associative arrays.

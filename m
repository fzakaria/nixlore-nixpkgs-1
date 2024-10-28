From: "Ben-PH" <Ben-PH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 17:46:50 +0000
Message-ID: <351928.rc1819495290@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819495290
X-GitHub-Login: Ben-PH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,274 @@
> [...]
> +    path: PathBuf,
> +    references: Vec<PathBuf>,
> +}
> +
> +#[derive(Debug, Deserialize)]
> +struct InputDrv {
> +    paths: Vec<PathBuf>,
> +    priority: i64,

priority comes up a lot. Consider type-wrapping:
```rust
/// i64 chosen for priorities because <reasons>
#[derive(...)]
pub struct Priority(i64);

// Useful impls here. deref, from, etc.
```

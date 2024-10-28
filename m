From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 18:54:58 +0000
Message-ID: <351928.rc1819591069@nixpkgs.nixlore.dev>
In-Reply-To: <351928.rc1819495290@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.rc1819495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819591069
X-GitHub-Login: K900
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

This one is for serde, the rest of the code uses `PriorityKey` which is kind of a wrapper.

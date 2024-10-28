From: "Ben-PH" <Ben-PH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 17:49:06 +0000
Message-ID: <351928.rc1819498701@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819498701
X-GitHub-Login: Ben-PH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,274 @@
> [...]
> +        })
> +        .collect()
> +}
> +
> +fn collect_paths_with_priority(
> +    roots: &[InputDrv], group_priority: i64,
> +        refs: &HashMap<PathBuf, Vec<PathBuf>>,
> +) -> anyhow::Result<HashMap<PathBuf, PriorityKey>> {

Consider BTreeMap if you haven't already. The sorting can come in handy, and the performance overhead is often trivial.

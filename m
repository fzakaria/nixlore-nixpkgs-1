From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Tue, 29 Oct 2024 11:33:54 +0000
Message-ID: <351928.rc1820627268@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1820627268
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,293 @@
> [...]
> +
> +fn extend_to_closure(
> +    roots: HashMap<PathBuf, PriorityKey>,
> +    refs: &HashMap<PathBuf, Vec<PathBuf>>,
> +) -> anyhow::Result<HashMap<PathBuf, PriorityKey>> {
> +    let mut path_map = HashMap::new();
> +
> +    for (root, priority) in roots {

This traverses on a HashMap with unspecific order, would it cause non-determinism?
I'd suggest to always stick on BTreeMap for determinism, unless there are serious performance issues.

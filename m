From: "Ben-PH" <Ben-PH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 17:57:23 +0000
Message-ID: <351928.rc1819509429@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819509429
X-GitHub-Login: Ben-PH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,274 @@
> [...]
> +    relative: PathBuf,
> +    priority: PriorityKey,
> +}
> +
> +fn collect_candidate_paths(
> +    paths: HashMap<PathBuf, PriorityKey>,
> +    mapper: impl Fn(&Path, &Path) -> Option<PathBuf>,
> +) -> anyhow::Result<HashMap<PathBuf, Vec<CandidatePath>>> {

from what I see, this is only used as an iterator. consider returning an `impl Iterator<Item = (PathBuf, Vec<CandidatePath>)>` instead of the hashmap.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 18:56:04 +0000
Message-ID: <351928.rc1819592954@nixpkgs.nixlore.dev>
In-Reply-To: <351928.rc1819509429@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.rc1819509429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819592954
X-GitHub-Login: K900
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

I don't really want to over-fancy-type this. It'll still have to be a map internally.

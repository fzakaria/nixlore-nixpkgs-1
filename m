From: "Ben-PH" <Ben-PH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Mon, 28 Oct 2024 18:00:30 +0000
Message-ID: <351928.rc1819513200@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1819513200
X-GitHub-Login: Ben-PH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,274 @@
> [...]
> +            .ok_or(anyhow!("candidate list empty"))?;
> +        final_plan.insert(path, best.root.join(best.relative));
> +    }
> +
> +    Ok(final_plan)
> +}
> +
> +fn build_env(out: &Path, plan: HashMap<PathBuf, PathBuf>) -> anyhow::Result<()> {

```suggestion
fn build_env<P: Iterator<Item = (&Path, &Path)>>(out: &Path, plan: P) -> anyhow::Result<()> {
```
...or something to that effect. This function only uses plan as an iterator already, meaning that "plan must be a concrete collection" is an over-constraint."

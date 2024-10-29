From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: rewrite env building
Date: Tue, 29 Oct 2024 11:40:47 +0000
Message-ID: <351928.rc1820636086@nixpkgs.nixlore.dev>
In-Reply-To: <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
References: <351928@nixpkgs.nixlore.dev> <351928.patch.a182a5324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351928#discussion_r1820636086
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -0,0 +1,293 @@
> [...]
> +
> +fn main() -> anyhow::Result<()> {
> +    let filename = env::var("NIX_ATTRS_JSON_FILE")?;
> +
> +    let reader = File::open(filename)?;
> +    let buf_reader = BufReader::new(reader);
> +
> +    let attrs: StructuredAttrsRoot = serde_json::from_reader(buf_reader)?;

I expect attrs to be small and can easily fit in memory. Then we don't need streaming reading which complicates deserialization code a lot.

```suggestion
    let attrs_json = fs::read_to_string(filename)?;
    let attrs: StructuredAttrsRoot = serde_json::from_str(attrs_json)?;
```

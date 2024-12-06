From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: update GitHub names
Date: Fri, 06 Dec 2024 10:26:34 +0000
Message-ID: <362107.rc1873003787@nixpkgs.nixlore.dev>
In-Reply-To: <362107.patch.7c4b1dc0d380@nixpkgs.nixlore.dev>
References: <362107@nixpkgs.nixlore.dev> <362107.patch.7c4b1dc0d380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362107#discussion_r1873003787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-maintainer-usernames/src/main.rs b/maintainers/scripts/check-maintainer-usernames/src/main.rs
> @@ -0,0 +1,42 @@
> [...]
> +
> +async fn real_main() -> Result<(), Box<dyn Error>> {
> +    let gh = octocrab::OctocrabBuilder::default()
> +        .personal_token(env::var("GITHUB_PAT").expect("no GITHUB_PAT configured"))
> +        .build()?;
> +
> +    // first run: nix-instantiate -A lib.maintainers --eval --strict --json > /tmp/x.json
> +    let data: serde_json::Value = serde_json::from_str(&fs::read_to_string("/tmp/x.json").await?)?;

```suggestion
    // first run: nix-instantiate -A lib.maintainers --eval --strict --json > maintainers.json
    let data: serde_json::Value = serde_json::from_str(&fs::read_to_string("maintainers.json").await?)?;
```

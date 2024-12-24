From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoy: init at 2.2.0
Date: Tue, 24 Dec 2024 12:17:25 +0000
Message-ID: <366784.rc1896702989@nixpkgs.nixlore.dev>
In-Reply-To: <366784.patch.3328bbbf5d2b@nixpkgs.nixlore.dev>
References: <366784@nixpkgs.nixlore.dev> <366784.patch.3328bbbf5d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366784#discussion_r1896702989
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # vendor folder exists
> +  vendorHash = null;
> +
> +  meta = {
> +    description = "Create self-documenting cli programs from YAML files";
> +    homepage = "https://github.com/ahoy-cli/ahoy";
> +    changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/v${version}";
```
Using `src.tag` in `meta.changelog` can be problematic when overriding the package.
https://github.com/NixOS/nixpkgs/issues/367739

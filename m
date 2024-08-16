From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Fri, 16 Aug 2024 06:57:17 +0000
Message-ID: <300532.rc1719431260@nixpkgs.nixlore.dev>
In-Reply-To: <300532.patch.5ae4eef56b03@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev> <300532.patch.5ae4eef56b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#discussion_r1719431260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -84,14 +92,15 @@ def main() -> None:
> [...]
>      crate_manifest = load_file(sys.argv[1])
>      workspace_manifest = top_cargo_toml["workspace"]
>  
>      if "workspace" in crate_manifest:
> -        return
> +        return print(
> +            f"{sys.argv[1]} is a workspace manifest, skipping", file=sys.stderr
> +        )

```suggestion
        print(
            f"{sys.argv[1]} is a workspace manifest, skipping", file=sys.stderr
        )
        return
```

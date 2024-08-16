From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Fri, 16 Aug 2024 11:38:35 +0000
Message-ID: <300532.rc1719729727@nixpkgs.nixlore.dev>
In-Reply-To: <300532.patch.5ae4eef56b03@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev> <300532.patch.5ae4eef56b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#discussion_r1719729727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -102,21 +111,15 @@ def main() -> None:
> [...]
> +
> +    if crate_manifest.get("lints", {}).get("workspace") is True:
> +        changed = True
>          crate_manifest["lints"] = workspace_manifest["lints"]
>  
>      if not changed:
> -        return
> +        return print(f"{sys.argv[1]} is unchanged, skipping", file=sys.stderr)

```suggestion
        print(f"{sys.argv[1]} is unchanged, skipping", file=sys.stderr)
        return
```

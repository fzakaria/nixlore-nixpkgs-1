From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Thu, 22 Aug 2024 11:23:05 +0000
Message-ID: <300532.rc1726870797@nixpkgs.nixlore.dev>
In-Reply-To: <300532.rc1719729727@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev> <300532.rc1719729727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#discussion_r1726870797
X-GitHub-Login: magistau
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

`return print(...)` is basically "exit with a message", semantically it's a single statement

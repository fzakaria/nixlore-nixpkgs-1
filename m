From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Thu, 10 Apr 2025 00:33:31 +0000
Message-ID: <300532.rc2036322572@nixpkgs.nixlore.dev>
In-Reply-To: <300532.rc2034460338@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev> <300532.rc2034460338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#discussion_r2036322572
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -19,53 +19,51 @@ def load_file(path: str) -> dict[str, Any]:
> [...]
> -            if isinstance(workspace_dep, str):
> -                workspace_dep = {"version": workspace_dep}
> +    if section == "package":
> +        table[key] = workspace_dep
> +        return True
>  
> -            final: dict[str, Any] = workspace_dep.copy()
> +    _ = assert_type(section, Literal["dependencies"])

UPD: no, it is not needed. `section` can only be `"dependencies"` or `"package"`, which is what it's called with, there's no need to check anything in runtime.

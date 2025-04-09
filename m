From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: Fix vendoring members when a manifest only inherits `lints` from the workspace
Date: Wed, 09 Apr 2025 18:42:21 +0000
Message-ID: <300532.rc2035929280@nixpkgs.nixlore.dev>
In-Reply-To: <300532.rc2034460338@nixpkgs.nixlore.dev>
References: <300532@nixpkgs.nixlore.dev> <300532.rc2034460338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300532#discussion_r2035929280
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

You are probably right, I might've forgotten that there's no type checking ran be nixpkgs tests here, if that's the case.

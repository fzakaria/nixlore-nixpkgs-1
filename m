From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: copy lints from workspace
Date: Sat, 16 Dec 2023 08:28:44 +0000
Message-ID: <274631.rc1428740126@nixpkgs.nixlore.dev>
In-Reply-To: <274631.rc1428739013@nixpkgs.nixlore.dev>
References: <274631@nixpkgs.nixlore.dev> <274631.rc1428739013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274631#discussion_r1428740126
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -96,6 +96,13 @@ def main() -> None:
>                  workspace_manifest, crate_manifest["target"][key]
>              )
>  
> +    if (
> +        "lints" in crate_manifest

No, I'm looking for crates that have `workspace = true` set in the lints block, e.g. see [typst-cli](https://github.com/typst/typst/blob/main/crates/typst-cli/Cargo.toml#L78) here

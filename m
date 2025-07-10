From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add necessary details to understand dep propagation
Date: Thu, 10 Jul 2025 18:53:03 +0000
Message-ID: <423954.rc2198469014@nixpkgs.nixlore.dev>
In-Reply-To: <423954.rc2198425043@nixpkgs.nixlore.dev>
References: <423954@nixpkgs.nixlore.dev> <423954.rc2198425043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423954#discussion_r2198469014
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -327,18 +327,54 @@ Dependency propagation takes cross compilation into account, meaning that depend
> [...]
> +| `host → target`     | attribute name      | offset   | typical purpose                             |
> +| ------------------- | ------------------- | -------- | ------------------------------------------- |
> +| `build --> build`   | `depsBuildBuild`    | `-1, -1` | compilers for build helpers                 |
> +| `build --> host`    | `nativeBuildInputs` | `-1, 0`  | build tools, compilers, setup hooks         |
> +| `build --> target`  | `depsBuildTarget`   | `-1, 1`  | compilers to build stdlibs to run on target |
> +| `host --> host`     | `depsHostHost`      | `0, 0`   | rarely used                                 |
> +| `host --> target`   | `buildInputs`       | `0, 1`   | libraries                                   |
> +| `target --> target` | `depsTargetTarget`  | `1, 1`   | stdlibs                                     |

changed to "stdlibs to run on target". because you basically only ever use this for the first step of a bootstrapping of a new platform.

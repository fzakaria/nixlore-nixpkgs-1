From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add necessary details to understand dep propagation
Date: Thu, 10 Jul 2025 18:43:52 +0000
Message-ID: <423954.rc2198442190@nixpkgs.nixlore.dev>
In-Reply-To: <423954.rc2198419816@nixpkgs.nixlore.dev>
References: <423954@nixpkgs.nixlore.dev> <423954.rc2198419816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423954#discussion_r2198442190
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -327,18 +327,54 @@ Dependency propagation takes cross compilation into account, meaning that depend
> [...]
> -| `host --> target`   | `buildInputs`       | `0, 1`   |
> -| `target --> target` | `depsTargetTarget`  | `1, 1`   |
> +| `host → target`     | attribute name      | offset   | typical purpose                             |
> +| ------------------- | ------------------- | -------- | ------------------------------------------- |
> +| `build --> build`   | `depsBuildBuild`    | `-1, -1` | compilers for build helpers                 |
> +| `build --> host`    | `nativeBuildInputs` | `-1, 0`  | build tools, compilers, setup hooks         |
> +| `build --> target`  | `depsBuildTarget`   | `-1, 1`  | compilers to build stdlibs to run on target |
> +| `host --> host`     | `depsHostHost`      | `0, 0`   | rarely used                                 |

Something that wants to build and run C programs at runtime would be `depsHostHost`. That actually came up recently on Matrix.

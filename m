From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Tue, 23 Sep 2025 06:56:45 +0000
Message-ID: <377405.rc2371345250@nixpkgs.nixlore.dev>
In-Reply-To: <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2371345250
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  rustPlatform,
> +  cargo,
> +  rustc,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "lintrunner";
> +  version = "0.12.7";

```suggestion
  version = "0.12.7-unstable-2025-07-03";
```
Since you aren't using the tagged release we should add the commit date here. Also please put a comment why the tagged release is not used. (And `meta.changelog` needs to be adjusted)

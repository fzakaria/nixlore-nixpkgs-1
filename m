From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 03:41:11 +0000
Message-ID: <276050.rc1451648678@nixpkgs.nixlore.dev>
In-Reply-To: <276050.patch.8710f4654443@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.patch.8710f4654443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451648678
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
> @@ -0,0 +1,340 @@
> [...]
> +    process = subprocess.Popen(
> +        [
> +            "nix",
> +            "build",
> +            "--impure",
> +            "--print-out-paths",
> +            "--no-link",
> +            "--experimental-features", "nix-command flakes",

Does `flakes` need to be in here as well? Does the new CLI need to be used at all, actually? It's still subject to change, right?

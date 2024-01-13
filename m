From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sat, 13 Jan 2024 18:46:11 +0000
Message-ID: <276050.rc1451587701@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451587701
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update.py b/pkgs/development/compilers/flutter/update.py
> @@ -0,0 +1,386 @@
> [...]
> +def nix_build(code):
> +    temp = tempfile.NamedTemporaryFile(mode='w')
> +    temp.write(code)
> +    temp.flush()
> +    os.fsync(temp.fileno())
> +
> +    process = subprocess.Popen(
> +        ["nix", "build", "--impure", "--print-out-paths", "--no-link", "--expr",

this depends on experimental features (nix-command). please add the necesarry flags for enabling the features in this command.

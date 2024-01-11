From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Thu, 11 Jan 2024 15:34:18 +0000
Message-ID: <276050.rc1449038650@nixpkgs.nixlore.dev>
In-Reply-To: <276050.r1815876985@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.r1815876985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1449038650
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update.py b/pkgs/development/compilers/flutter/update.py
> @@ -0,0 +1,359 @@
> [...]
> +            }
> +        """.strip(),
> +    }
> +    result_dict = {}
> +    for (platform, code) in code.items():
> +        stderr = nix_build_to_fail(code % (dartVersion))
> +
> +        pattern = re.compile(r"got:\s+(.+?)\n")

You can replicate Nix hashes using the Python stdlib

Example: https://github.com/lucasew/playground/blob/master/piton/fetch-sri-sha256.py

Note that it only works with single files.

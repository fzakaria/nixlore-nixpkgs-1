From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 11 Dec 2023 16:13:59 +0000
Message-ID: <272380.rc1422743980@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1422486565@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1422486565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1422743980
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/compress-deps-json.py b/pkgs/build-support/gradle/compress-deps-json.py
> @@ -0,0 +1,94 @@
> +import json

it's not implemented in Nix because

1. it's a fairly complex piece of logic (which used to be even more complex)
2. it runs in a shell script
3. Nix doesn't have JSON pretty printing

If you can produce identical JSON files in Nix I'd be willing to replace the code with Nix.

To get the original files, you can modify Gradle's fetch-deps.nix to write the processed data to disk instead of passing it to mitm-cache.fetch

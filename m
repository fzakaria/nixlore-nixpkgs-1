From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Sun, 22 Oct 2023 09:11:12 +0000
Message-ID: <262424.rc1367867855@nixpkgs.nixlore.dev>
In-Reply-To: <262424.rc1367850973@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.rc1367850973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1367867855
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,97 +1,133 @@
> [...]
> +        "ia32" = "sha256-1v2ERpnKNuPV/lEKyi1HzhgTR8++MBqkzq3SChblTM8=";
> +        "x64" = "sha256-mUeTD2lVhouHYZzFAwrT/sTfPdwzhpgBuGUQdvKjUCQ=";
> +      }."${flavor + bits}";
> +    };
>  
> -  # we have runtime deps like sqlite3 that should remain
> -  dontPatchELF = true;
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];

no files starring with `.` or containing `wrapped`. i ran `result/bin/nw foo` where `foo` was a directory containing the hello world from nwjs.org quickstart wiki. not a big deal either way.

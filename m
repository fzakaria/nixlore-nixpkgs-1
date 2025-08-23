From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: fix cross, reduce closure size
Date: Sat, 23 Aug 2025 17:18:46 +0000
Message-ID: <396787.rc2296233320@nixpkgs.nixlore.dev>
In-Reply-To: <396787.rc2296232998@nixpkgs.nixlore.dev>
References: <396787@nixpkgs.nixlore.dev> <396787.rc2296232998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396787#discussion_r2296233320
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/fix-cc-detection.patch b/pkgs/development/python-modules/pypdfium2/fix-cc-detection.patch
> @@ -0,0 +1,25 @@
> [...]
> +-            args.cpp = ["cpp"]
> +-        elif shutil.which("clang"):
> +-            args.cpp = ["clang", "-E"]
> +-        else:
> +-            raise RuntimeError("C pre-processor auto-detection failed: neither gcc nor clang available.")
> +-    
> ++        print("cpp argument ignored for nix build")
> ++    args.cpp = ["@cc@", "-E"]

See https://github.com/pypdfium2-team/pypdfium2/blob/f5c1e8b39b25480cb89f8153093ee1c30a3bdf78/setupsrc/pypdfium2_setup/base.py#L708-L711

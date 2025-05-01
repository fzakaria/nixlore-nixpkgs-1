From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: fix update script
Date: Thu, 01 May 2025 19:03:03 +0000
Message-ID: <403379.rc2070671065@nixpkgs.nixlore.dev>
In-Reply-To: <403379.rc2070650152@nixpkgs.nixlore.dev>
References: <403379@nixpkgs.nixlore.dev> <403379.rc2070650152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403379#discussion_r2070671065
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gildas/update.py b/pkgs/by-name/gi/gildas/update.py
> @@ -85,11 +85,14 @@ def get_hash(srcVersion):
>      """
>  
>      url = f"http://www.iram.fr/~gildas/dist/gildas-src-{srcVersion}.tar.xz"
> -    srcHash = (
> -        subprocess.check_output(["nix-prefetch-url", url, "--unpack"]).decode().strip()
> +    srcHash = subprocess.check_output(["nix-prefetch-url", url]).decode().strip()

The new version of the update patch convert the hash returned by `nix-prefetch-url` in SRI format, which is I think what it is required. I did check that the package updates correctly (no more hash mismatch).

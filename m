From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: fix update script
Date: Thu, 01 May 2025 19:01:10 +0000
Message-ID: <403379.rc2070666361@nixpkgs.nixlore.dev>
In-Reply-To: <403379.rc2070650152@nixpkgs.nixlore.dev>
References: <403379@nixpkgs.nixlore.dev> <403379.rc2070650152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403379#discussion_r2070666361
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

Thanks for the feedback .

The path is sent to stderr:

```
> nix-prefetch-url https://metaschool.so/articles/what-is-block-timestamp-in-solidity > test
path is '/nix/store/1xkpdfqp660n62y7frszlhqlk3jy7bhr-what-is-block-timestamp-in-solidity'
> cat test
0hs4gnl8v2g3xyx6184d313wj929wnq3p7qhrk4wczm1b63crmwr
```

Indeed the previous version of the script updated the `hash` attribute correctly (in the sense that the value was the same as the one returned by `nix-prefetch-url`), but the update failed because of a hash mismatch.

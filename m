From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: fix update script
Date: Thu, 01 May 2025 18:48:08 +0000
Message-ID: <403379.rc2070650152@nixpkgs.nixlore.dev>
In-Reply-To: <403379.patch.831796f08d4d@nixpkgs.nixlore.dev>
References: <403379@nixpkgs.nixlore.dev> <403379.patch.831796f08d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403379#discussion_r2070650152
X-GitHub-Login: JohnRTitor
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

I missed this during initial review:

but for me nix-prefetch-url also returns the path name, so perhaps we need to get the second line from the decoded output?

```
❯  nix-prefetch-url https://metaschool.so/articles/what-is-block-timestamp-in-solidity 
path is '/nix/store/1xkpdfqp660n62y7frszlhqlk3jy7bhr-what-is-block-timestamp-in-solidity'
0hs4gnl8v2g3xyx6184d313wj929wnq3p7qhrk4wczm1b63crmwr
```

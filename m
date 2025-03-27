From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Thu, 27 Mar 2025 15:37:51 +0000
Message-ID: <393381.rc2016965012@nixpkgs.nixlore.dev>
In-Reply-To: <393381.rc2014070688@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev> <393381.rc2014070688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#discussion_r2016965012
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -54,19 +54,46 @@
>    } ''
>      echo "Checking:"
>      printf '%s\n' "$assertion"
> -    if ! diffoscope --no-progress --text-color=always --exclude-directory-metadata=no -- "$actual" "$expected"
> +    # --exclude-directory-metadata=yes: This reports false positives such as the internal directory sizes,
> +    # so we work around this by excluding the directory metadata, and then checking the executable bits later.

IIUC `diffoscope` considers the executable bit of a file to be part of the directory, and not part of a file, similarly to the typical unix file system data model or even that of Git. This is different from the NAR data model.

```
directory entry:
  name  ->  mode,  content/inode
                   ^^^^^^^^^^^^^--- diffoscope unit of composition
NAR item ("File System Object")
            mode,  content
            ^^^^^^^^^^^^^^--------- NAR unit of composition 
                                    store path content root

```

> Do we need to check executable bit for directories?

Indeed NAR does not record this bit, so we shouldn't encounter any differences there.
This seems to be a bug in Nix store path canonicalization.
What kind of store did you use to achieve this - what does `nix store ping` say?

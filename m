From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Fri, 10 Jan 2025 20:34:09 +0000
Message-ID: <371189.rc1911290397@nixpkgs.nixlore.dev>
In-Reply-To: <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev> <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#discussion_r1911290397
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -247,6 +254,12 @@ in
>      mkdir -p $libExecPath
>      unzip -d $libExecPath out/Release/dist.zip
>  
> +    # Create reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
> +    tar --sort=name \
> +      --mtime="@$SOURCE_DATE_EPOCH" \
> +      --owner=0 --group=0 --numeric-owner \

For reference, over at chromium: https://github.com/NixOS/nixpkgs/blob/85795c79e95877dafcb1a202d275b09b84a20f4e/pkgs/applications/networking/browsers/chromium/common.nix#L228-L237

I think `reproducible-builds.org` made changes to their suggestions again, good to know.

Using `--owner=0` instead of `--owner=root` sounds to me, even if it resolves to effectively the same due thanks to Nix and its sandbox.

Likewise, using `--mtime="@$SOURCE_DATE_EPOCH"` instead of `--mtime="1970-01-01"` solves the timezone ambiguity (without using `"1970-01-01Z"`), if Nix wouldn't handle that for us already.

I think I will apply those changes to our chromium tar generation, assuming I won't forget :)

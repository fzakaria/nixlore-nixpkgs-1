From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 23:18:47 +0000
Message-ID: <359152.rc1861337132@nixpkgs.nixlore.dev>
In-Reply-To: <359152.rc1861323417@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.rc1861323417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861337132
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    downloadToTemp = true;
> +    recursiveHash = true;
> +    postFetch = ''
> +      # Step 1: Unpack and extract
> +      dpkg-deb -x $downloadedFile $out
> +
> +      # Step 2: Fix dangling symlinks
> +      find "$out" -type l | while read -r symlink; do

So, just confirming, you'd like me to make this modification:

```suggestion
      find "$out" -type l | while IFS= read -r -d '' symlink; do
```

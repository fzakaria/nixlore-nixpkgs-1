From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-releaser: init at 0.1.1
Date: Wed, 27 Dec 2023 14:04:32 +0000
Message-ID: <276698.rc1437062672@nixpkgs.nixlore.dev>
In-Reply-To: <276698.patch.cd8c758a052d@nixpkgs.nixlore.dev>
References: <276698@nixpkgs.nixlore.dev> <276698.patch.cd8c758a052d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276698#discussion_r1437062672
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-releaser/package.nix b/pkgs/by-name/gi/git-releaser/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tool for creating Git releases based on Semantic Versioning";
> +    homepage = "https://github.com/git-releaser/git-releaser";
> +    changelog = "https://github.com/git-releaser/git-releaser/releases/tag/v${version}";
> +    maintainers = with maintainers; [ jakuzure ];
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
```
We don't need to set the platforms because `buildGoModule` sets them.
https://github.com/NixOS/nixpkgs/blob/5ff137aa81ff67b11459da96ea245970d9adc061/pkgs/build-support/go/module.nix#L294-L297

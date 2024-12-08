From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legends-of-equestria: init at 2024.05.01
Date: Sun, 08 Dec 2024 14:20:53 +0000
Message-ID: <296316.rc1874840569@nixpkgs.nixlore.dev>
In-Reply-To: <296316.patch.add9b9454827@nixpkgs.nixlore.dev>
References: <296316@nixpkgs.nixlore.dev> <296316.patch.add9b9454827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296316#discussion_r1874840569
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +      }
> +      ''
> +        export HOME=$(mktemp -d)
> +        dest=$HOME/mega-loe
> +        mkdir -p $dest
> +        mega-get "$url" $dest
> +        mkdir -p $out
> +        unzip -d $out $dest/$(ls $dest)

```suggestion
        unzip -d $out $dest/*.zip
```
unzip would only unpack zip files, right?

And I think https://mywiki.wooledge.org/ParsingLs applies here.

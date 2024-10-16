From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 08:09:12 +0000
Message-ID: <348717.rc1802575787@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802575787
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  preConfigure = ''
> +    # build sandbox do not provide network
> +    rm pkg/aria2/rpc/client_test.go pkg/aria2/rpc/call_test.go
> +
> +    # use matched web files
> +    rm -rf public/dist
> +    cp ${web} dist.tar.gz
> +    tar -xzf dist.tar.gz

```suggestion
    tar -xzf ${web}
```

No need to `cp`.

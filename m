From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at 0.0.38
Date: Fri, 19 Jan 2024 04:49:58 +0000
Message-ID: <279961.rc1458341695@nixpkgs.nixlore.dev>
In-Reply-To: <279961.patch.164d22959acc@nixpkgs.nixlore.dev>
References: <279961@nixpkgs.nixlore.dev> <279961.patch.164d22959acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279961#discussion_r1458341695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postConfigure = ''
> +    chmod -R u+w vendor
> +    rm -rf vendor/github.com/foxglove/mcap/go/{mcap,ros}
> +    cp -r ../../{mcap,ros} vendor/github.com/foxglove/mcap/go
> +  '';
> +
> +  # tests segfault
> +  doCheck = false;

```suggestion
 checkFlags = [
    # requires git-lfs and network
    # https://github.com/foxglove/mcap/issues/895
    "-skip=TestCat|TestInfo"
  ];
```
packages can not be producing segfaults / failing tests without reasons. can you file an bug upstream and resolve the issues? ... looks like a bug was already filed: https://github.com/foxglove/mcap/issues/895
so just disabling the failing test seems fine as there is no network access in the sandbox

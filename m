From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at 0.0.38
Date: Sun, 21 Jan 2024 19:07:58 +0000
Message-ID: <279961.rc1461062880@nixpkgs.nixlore.dev>
In-Reply-To: <279961.rc1458341695@nixpkgs.nixlore.dev>
References: <279961@nixpkgs.nixlore.dev> <279961.rc1458341695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279961#discussion_r1461062880
X-GitHub-Login: squalus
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

I added your suggested change and verified the build works.

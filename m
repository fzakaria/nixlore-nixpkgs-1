From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Thu, 20 Jun 2024 13:07:28 +0000
Message-ID: <296637.rc1647548583@nixpkgs.nixlore.dev>
In-Reply-To: <296637.rc1647458084@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.rc1647458084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1647548583
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmr-btc-swap/package.nix b/pkgs/by-name/xm/xmr-btc-swap/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postPatch = ''
> +    rm swap/build.rs
> +  '';
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  env.VERGEN_GIT_DESCRIBE = version;
> +  doCheck = false;

I don't really know why the test failed. It requires docker and fails after a long time with "failed to create docker network".

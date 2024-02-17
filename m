From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Add test for object store
Date: Sat, 17 Feb 2024 16:58:03 +0000
Message-ID: <288323.rc1493369474@nixpkgs.nixlore.dev>
In-Reply-To: <288323.patch.99702c819a03@nixpkgs.nixlore.dev>
References: <288323@nixpkgs.nixlore.dev> <288323.patch.99702c819a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288323#discussion_r1493369474
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
> @@ -0,0 +1,97 @@
> [...]
> +    nextcloud.succeed("curl -sSf http://nextcloud/login")
> +    nextcloud.succeed(
> +        "${withRcloneEnv} ${copySharedFile}"
> +    )
> +    client.wait_for_unit("multi-user.target")
> +    client.succeed(
> +        "${withRcloneEnv} ${diffSharedFile}"
> +    )

I think it would also be nice to ensure that the data is actually in the S3 bucket (should be doable with `awscli`). Otherwise there's a risk that we miss some regressions where Nextcloud fails to connect to S3 at all.

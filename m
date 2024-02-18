From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Add test for object store
Date: Sun, 18 Feb 2024 14:51:45 +0000
Message-ID: <288323.rc1493782503@nixpkgs.nixlore.dev>
In-Reply-To: <288323.rc1493369474@nixpkgs.nixlore.dev>
References: <288323@nixpkgs.nixlore.dev> <288323.rc1493369474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288323#discussion_r1493782503
X-GitHub-Login: onny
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

i tried to use minio-client "mc" which works fine in a virtual machine but somehow not in the test environment :( somehow this is really complicated ....

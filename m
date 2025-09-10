From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 10 Sep 2025 22:26:02 +0000
Message-ID: <406847.rc2338046349@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2338046349
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ente/default.nix b/nixos/tests/ente/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  testScript = ''
> +    minio.start()
> +    minio.wait_for_unit("minio.service")
> +    minio.wait_for_open_port(9000)
> +
> +    # Create a test bucket on the server
> +    minio.succeed("mc config host add minio http://localhost:9000 ${accessKey} ${secretKey} --api s3v4")

Test is failing here, I think the `config` subcommand has been deprecated: https://github.com/minio/mc/issues/5206

```suggestion
    minio.succeed("mc alias set minio http://localhost:9000 ${accessKey} ${secretKey} --api s3v4")
```

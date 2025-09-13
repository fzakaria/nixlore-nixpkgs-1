From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Sat, 13 Sep 2025 09:06:41 +0000
Message-ID: <406847.rc2346169954@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2338046349@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2338046349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2346169954
X-GitHub-Login: oddlama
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

Yep good catch, thanks!

From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 10 Sep 2025 22:36:45 +0000
Message-ID: <406847.rc2338058609@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2338046349@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2338046349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2338058609
X-GitHub-Login: iedame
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

Good catch! It has indeed been deprecated: https://help.ente.io/self-hosting/troubleshooting/docker#minio-provisioning-error

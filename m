From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mountpoint-s3: init at 1.3.2
Date: Fri, 12 Jan 2024 07:44:28 +0000
Message-ID: <280289.rc1449984152@nixpkgs.nixlore.dev>
In-Reply-To: <280289.patch.2c3349ccfa07@nixpkgs.nixlore.dev>
References: <280289@nixpkgs.nixlore.dev> <280289.patch.2c3349ccfa07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280289#discussion_r1449984152
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mountpoint-s3/package.nix b/pkgs/by-name/mo/mountpoint-s3/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake pkg-config rustPlatform.bindgenHook ];
> +  buildInputs = [ fuse3 ];
> +
> +  checkFlags = [
> +    #thread 's3_crt_client::tests::test_expected_bucket_owner' panicked at mountpoint-s3-client/src/s3_crt_client.rs:1123:47:
> +    #Create test client: ProviderFailure(Error(1173, "aws-c-io: AWS_IO_TLS_ERROR_DEFAULT_TRUST_STORE_NOT_FOUND, Default TLS trust store not found on this system. Trusted CA certificates must be installed, or \"override default trust store\" must be used while creating the TLS context."))
> +    #

I've tried to resolve this with setting up `SSL_CERT_FILE`, but it didn't help, ideas are welcome.

Like in: https://github.com/NixOS/nixpkgs/blob/376f7bc0f4b22f054dbeb6cf4ea5ba2a25e7cd3d/pkgs/applications/networking/cluster/habitat/default.nix#L51-L55

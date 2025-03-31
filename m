From: "Arbel-arad" <Arbel-arad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Mon, 31 Mar 2025 12:43:34 +0000
Message-ID: <394849.rc2020976464@nixpkgs.nixlore.dev>
In-Reply-To: <394849.rc2020952197@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.rc2020952197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2020976464
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    protobuf
> +  ];
> +
> +  buildInputs = [
> +    tpm2-tss
> +  ];
> +
> +  doCheck = false;

i did state in the PR, the tests looks like the tests try to use the TPM which isn't available in the build process and wouldn't be deterministic anyway, that would require changes upstream for a more minimal test mode.

From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Sun, 13 Apr 2025 18:58:03 +0000
Message-ID: <398406.rc2041187716@nixpkgs.nixlore.dev>
In-Reply-To: <398406.patch.af53253aa9f3@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.patch.af53253aa9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2041187716
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  # Integration tests require internet access for dictionaries
> +  doCheck = false;
> +

```suggestion

passthru.updateScript = nix-update-script { };

```

This should make updating easier in the future (I suppose, not sure if it holds for Rust projects as easy as for others).
Other Rust-based packages have it too.

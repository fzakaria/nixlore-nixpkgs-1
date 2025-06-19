From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc64fast-nvme: init at 1.2.0
Date: Thu, 19 Jun 2025 01:51:35 +0000
Message-ID: <411239.rc2155861752@nixpkgs.nixlore.dev>
In-Reply-To: <411239.patch.b097a16254b3@nixpkgs.nixlore.dev>
References: <411239@nixpkgs.nixlore.dev> <411239.patch.b097a16254b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411239#discussion_r2155861752
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crc64fast-nvme/package.nix b/pkgs/by-name/cr/crc64fast-nvme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postInstall = ''
> +      mv $out/bin/build_table $out/bin/pclmulqdq_build_table
> +    mkdir $out/include
> +    cp crc64fast_nvme.h $out/include/

```suggestion
    mv $out/bin/build_table $out/bin/pclmulqdq_build_table
    install -Dm644 crc64fast_nvme.h -t $out/include/
```

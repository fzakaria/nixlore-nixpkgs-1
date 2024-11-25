From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Mon, 25 Nov 2024 20:38:53 +0000
Message-ID: <358794.rc1857317201@nixpkgs.nixlore.dev>
In-Reply-To: <358794.patch.9b0e7e5e504f@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.patch.9b0e7e5e504f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1857317201
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +
> +    outputHashes = {
> +      "lb-fonts-0.1.5" = "sha256-WPUj+vn/E7uZrYvrpDonHQawEggKu+nvE0CVBPbDtyM=";
> +      "lb-pdf-0.2.3" = "sha256-1Fj1qGxtZnUIwH+x2XZTXYufc+ECcr5/P+6ERuc8PvU=";
> +      "minidom-0.15.3" = "sha256-V3Xy7r3eBheMlvVpGC/M/lTS7sM0C3L7ATRoeuM5c2A=";
> +    };
> +  };

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-+M+wL26KDbLKhcujPyWAsTlXwLrQVCUbTnnu/7sXul4=";
```
The [new cargo fetcher](https://github.com/NixOS/nixpkgs/commit/66855adbbfa848dcfa99cd707949d442cfa19524) eliminates the need for including `Cargo.lock` in nixpkgs

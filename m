From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Wed, 04 Dec 2024 18:00:59 +0000
Message-ID: <302495.rc1870035702@nixpkgs.nixlore.dev>
In-Reply-To: <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev> <302495.patch.1cdf8509e6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1870035702
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "mouse_position-0.1.3" = "sha256-aYgWaozAECw+RzD2cOT7OxYzKJd2MlLsXkqW27BjSwI=";
> +    };
> +  };

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
Then we do not need to copy Cargo.lock here

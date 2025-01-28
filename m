From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-gg: init at 0.1.1
Date: Tue, 28 Jan 2025 23:18:27 +0000
Message-ID: <374196.rc1932994052@nixpkgs.nixlore.dev>
In-Reply-To: <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev> <374196.patch.426eb62a5d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196#discussion_r1932994052
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-gg/package.nix b/pkgs/by-name/ca/cargo-gg/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    domain = "gitlab.scd31.com";
> +    owner = "stephen";
> +    repo = "cargo-gg";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-SnxMY8HDVIVp6zNGFiGZDJK0B76rktKhOw/Xtad96SA=";
> +  };
> +
> +  cargoHash = "sha256-WVjM7z6blk4CBO3FpzXfiiopu/lsTnzt2XnreLizMKM=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "<the-new-hash-here>";
```
the current default fetcher is in the process of being phased out due to cargo changing its implementation, thus breaking all FOD hashes.
`useFetchCargoVendor` lets you opt into the new, more stable fetcher.
Don't forget to update the hash!

(the boolean flag will be removed once it becomes the new default)

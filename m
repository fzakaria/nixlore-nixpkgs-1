From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 02:19:13 +0000
Message-ID: <289152.rc1491885606@nixpkgs.nixlore.dev>
In-Reply-To: <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev> <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152#discussion_r1491885606
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/figurine/default.nix b/pkgs/tools/misc/figurine/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "figurine";
> +    rev = "v${version}";
> +    hash = "sha256-1q6Y7oEntd823nWosMcKXi6c3iWsBTxPnSH4tR6+XYs=";
> +  };
> +
> +  vendorSha256 = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";
> +
> +  meta = with lib; {

```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
    "-X main.currentSha=${src.rev}"
  ];

  meta = with lib; {
```

Those `ldflags` are used in the upstream https://github.com/arsham/figurine/blob/v1.3.0/Makefile#L61 and provide version info for the `version` sub-command.


```bash
# before
❯ result/bin/figurine version
figurine version development (N/A)

# after
❯ result/bin/figurine version
figurine version 1.3.0 (v1.3.0)
```

While upstream does technically specify different values using `git describe` and `git rev-parse`, which we could do as well, this is much easier and is usually good enough.

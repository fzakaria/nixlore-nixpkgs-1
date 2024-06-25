From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlfmt: 0.12.1 -> 0.13.0
Date: Tue, 25 Jun 2024 07:27:46 +0000
Message-ID: <322310.rc1652145151@nixpkgs.nixlore.dev>
In-Reply-To: <322310.patch.0580f8d61a1c@nixpkgs.nixlore.dev>
References: <322310@nixpkgs.nixlore.dev> <322310.patch.0580f8d61a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322310#discussion_r1652145151
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yamlfmt/default.nix b/pkgs/development/tools/yamlfmt/default.nix
> @@ -2,18 +2,18 @@
> [...]
> -    sha256 = "sha256-VAXDkD4JLoiTomCNtuex/ZEAZtWDEEg5cxETYemvQW8=";
> +    hash = "sha256-B1bRYG7ldewdyK8K2Yy5liQcEqv/3/67cQD8JKp8vQI=";
>    };
>  
>    vendorHash = "sha256-UfULQw7wAEJjTFp6+ACF5Ki04eFKeUEgmbt1c8pUolA=";
>  
> -  doCheck = false;
> +  ldflags = [ "-s" "-w" ];

How about filling version?

```suggestion
  ldflags = [ "-s" "-w" "-X=main.version=${version}" "-X=main.commit=${src.rev}" ];
```


It changes 

```
yamlfmt dev (none)
```

to

```
yamlfmt 0.13.0 (v0.13.0)
```

I don't have confidence. We should fill git ref as pdfcpu or these src.rev.

https://github.com/NixOS/nixpkgs/blob/747d748f3c041e199add6df38555adc176eabfeb/pkgs/applications/graphics/pdfcpu/default.nix#L11-L58

But at least having a major version helps me a lot.

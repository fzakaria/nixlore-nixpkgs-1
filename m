From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Mon, 16 Dec 2024 21:37:48 +0000
Message-ID: <365690.rc1887615667@nixpkgs.nixlore.dev>
In-Reply-To: <365690.rc1887603455@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.rc1887603455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1887615667
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  vendorHash = "sha256-jRJX4hvfRuhR5TlZe7LsXaOlUCwmQGem2QKlX3vuk8c=";
> +
> +  subPackages = [ "cmd/" ];
> +
> +  postBuild = ''
> +    mv "$GOPATH/bin/cmd" "$GOPATH/bin/$mainProgram"
> +  '';

Ah I see why we have to do this. The source layout is cursed.

```text
amazon-ec2-metadata-mock/
└── cmd/
    └── amazon-ec2-metadata-mock.go
```

We can only do `cmd` for subpackages since each folder is its own package. Since there's no `ec2-metadata-mock` folder, we can't do `cmd/ec2-metadata-mock`. Upstream would need this layout instead:

```text
amazon-ec2-metadata-mock/
└── cmd/
    └── ec2-metadata-mock/
        └── *.go
```

From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Tue, 12 Dec 2023 14:42:38 +0000
Message-ID: <273438.rc1424098008@nixpkgs.nixlore.dev>
In-Reply-To: <273438.rc1422450315@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.rc1422450315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1424098008
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,16 +2,36 @@
> [...]
> +    "-X main.version=v${version}"
> +  ];
> +
> +  # ldflags based on metadata from git and source
> +  preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"
> +    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
> +  '';

@doronbehar I've updated this PR accordingly, unfortunately pdfcpu version 0.6.0 expects `commit` to be 8 characters and panics otherwise (see [`cmd/pdfcpu/process.go:143`](https://github.com/pdfcpu/pdfcpu/blob/master/cmd/pdfcpu/process.go#L143)); PR [`pdfcpu/pdfcpu#752`](https://github.com/pdfcpu/pdfcpu/pull/752) is a proposal to remedy this. Until that PR is merged or the issue otherwise resolved the pdfcpu package needs to provide 8 characters to  `main.commit`. Because the package's version (`0.6.0`) is only 5 characters I took the liberty of padding it with a zero width space ([U+200B](https://symbl.cc/en/200B/)).

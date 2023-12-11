From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Mon, 11 Dec 2023 13:13:01 +0000
Message-ID: <273438.rc1422450315@nixpkgs.nixlore.dev>
In-Reply-To: <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1422450315
X-GitHub-Login: doronbehar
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

If that is all the purpose of the above `postFetch`, maybe we can fool the ldflags to simply:

```nix
ldflags = [
  "-X main.date=1970-01-01"
  "-X main.commit=${version}"
];
```

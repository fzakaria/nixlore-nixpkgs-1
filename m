From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.22.3 -> 0.27.0
Date: Wed, 10 Jan 2024 12:17:24 +0000
Message-ID: <279776.rc1447310083@nixpkgs.nixlore.dev>
In-Reply-To: <279776.patch.3144139e39ed@nixpkgs.nixlore.dev>
References: <279776@nixpkgs.nixlore.dev> <279776.patch.3144139e39ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279776#discussion_r1447310083
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
> @@ -2,16 +2,18 @@
> [...]
>      owner = "runatlantis";
>      repo = "atlantis";
>      rev = "v${version}";
> -    sha256 = "sha256-A/FT9t5Z+Iw1mVwS3d5Cc86A9e6jVbEtmEWroVUhhtw=";
> +    hash = "sha256-a+xrmEHkSh5kicxIIxnoXgF9ep2ay5kCXwMR2sAVJIA=";
>    };
> +  date = "1970-01-01T00:00:00Z";
> +  ldflags = [ "-X=main.version=${version}" "-X=main.date=${date}"];

```suggestion
  ldflags = [
    "-X=main.version=${version}"
    "-X=main.date=1970-01-01T00:00:00Z"
  ];
```

There is no need to add `date` as an attr to the derivation

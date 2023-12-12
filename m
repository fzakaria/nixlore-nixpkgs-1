From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Tue, 12 Dec 2023 08:05:44 +0000
Message-ID: <273438.rc1423592578@nixpkgs.nixlore.dev>
In-Reply-To: <273438.rc1422450315@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.rc1422450315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1423592578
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

As for the `main.commit` information - it is trivial to infer the commit hash from the version - and definitely upstream should be able to do that themselves. As for the date of commit, that's also infer-able from the version if you trust the distribution to not do funky stuff when distributing a package built from source. I think that these attributes are relevant for those who really build from source, and not for distributors who strictly stick to releases.

Maybe I wouldn't have minded if this wasn't a package I maintain, but I do :) - I don't like the maintenance overhead of the Git clone vs the GitHub tarball and I also prefer the `ldflags` to be cleanly set. I also had a bit experience communicating with upstream, and I'm fairly sure they won't mind too much that this is how we distribute.

Perhaps we can insert the word `Nix` to indicate that Nix built and packaged the executable, with something like:

```nix
ldflags = [
  "-X main.date=1970-01-01 (Nix)"
  "-X main.commit=${version}"
];
```

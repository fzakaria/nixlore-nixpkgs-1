From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] myks: Init at 3.4.4
Date: Sat, 11 May 2024 18:05:42 +0000
Message-ID: <310785.rc1597486918@nixpkgs.nixlore.dev>
In-Reply-To: <310785.patch.0b85c40042d8@nixpkgs.nixlore.dev>
References: <310785@nixpkgs.nixlore.dev> <310785.patch.0b85c40042d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310785#discussion_r1597486918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  subPackages = ".";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.commit=nixpkg-${src.rev}"
> +    "-X main.date=1970-01-01"

There were issues in the past with white spaces.

```suggestion
    "-X=main.version=${version}"
    "-X=main.commit=nixpkg-${src.rev}"
    "-X=main.date=1970-01-01"
```

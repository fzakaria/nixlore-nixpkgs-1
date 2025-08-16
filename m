From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.3.1
Date: Sat, 16 Aug 2025 00:22:53 +0000
Message-ID: <282848.rc2280062426@nixpkgs.nixlore.dev>
In-Reply-To: <282848.patch.e17e12bb2bf0@nixpkgs.nixlore.dev>
References: <282848@nixpkgs.nixlore.dev> <282848.patch.e17e12bb2bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282848#discussion_r2280062426
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-feUaNnAZRZHJd+NvwgM+YwaEXjH9GqlkPH5BgWzubYs=";
> +  };
> +
> +  # we usually don't have access to the commit hashes
> +  postPatch = ''
> +    substituteInPlace build.gradle \
> +      --replace "git rev-parse --short HEAD" "echo nixos"

```suggestion
      --replace-fail "git rev-parse --short HEAD" "echo nixos"
```
--replace outdate

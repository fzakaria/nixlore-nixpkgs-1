From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Thu, 10 Oct 2024 22:27:43 +0000
Message-ID: <346463.rc1796165579@nixpkgs.nixlore.dev>
In-Reply-To: <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1796165579
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    leaveDotGit = true;
> +    # Delete .git folder for better reproducibility
> +    # TODO: fix GITCOUNT is always 1 but is not used in Linux Build anyway
> +    postFetch = ''
> +      cd $out
> +      git rev-parse --short HEAD > $out/GITREV
> +      git rev-list --count HEAD > $out/GITCOUNT
> +      find "$out" -name .git -print0 | xargs -0 rm -rf

Nit: Why not simply

```suggestion
      rm -rf $out/.git
```

?

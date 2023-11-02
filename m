From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init non-bootstrap stage0-posix tools
Date: Thu, 02 Nov 2023 18:52:30 +0000
Message-ID: <262744.rc1380645936@nixpkgs.nixlore.dev>
In-Reply-To: <262744.patch.93db87d3af9c@nixpkgs.nixlore.dev>
References: <262744@nixpkgs.nixlore.dev> <262744.patch.93db87d3af9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262744#discussion_r1380645936
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m2/m2-planet/package.nix b/pkgs/by-name/m2/m2-planet/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  # Don't use vendored M2libc
> +  postPatch = ''
> +    rmdir M2libc
> +    ln -s ${m2libc}/include/M2libc M2libc
> +  '';
> +

Let's add a comment to explain why we're disabling fortify here:


```suggestion
# Upstream overrides the optimisation to be -O0, which is incompatible with fortify. Let's disable it.
```

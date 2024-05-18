From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Sat, 18 May 2024 13:32:47 +0000
Message-ID: <312290.rc1605790866@nixpkgs.nixlore.dev>
In-Reply-To: <312290.rc1604433454@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev> <312290.rc1604433454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#discussion_r1605790866
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -10,18 +10,39 @@
> [...]
> +  postConfigure = ''
> +    rm lib/gi-crystal
> +    cp -rL lib lib-mut
> +    chmod -R +w lib-mut
> +    rm -rf lib
> +    mv lib-mut lib
> +  '';
> +

Done

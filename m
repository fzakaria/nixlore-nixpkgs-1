From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark-server: init at 2.1.5
Date: Mon, 28 Oct 2024 15:20:16 +0000
Message-ID: <351743.rc1819264541@nixpkgs.nixlore.dev>
In-Reply-To: <351743.rc1819229126@nixpkgs.nixlore.dev>
References: <351743@nixpkgs.nixlore.dev> <351743.rc1819229126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351743#discussion_r1819264541
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD > $out/COMMIT
> +      # '0000-00-00T00:00:00Z'
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';

https://github.com/NixOS/nixpkgs/pull/256270

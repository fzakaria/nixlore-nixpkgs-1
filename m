From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: 2022-09-29 -> 2024-06-17a
Date: Wed, 26 Jun 2024 10:05:26 +0000
Message-ID: <322421.rc1654519396@nixpkgs.nixlore.dev>
In-Reply-To: <322421.rc1654387355@nixpkgs.nixlore.dev>
References: <322421@nixpkgs.nixlore.dev> <322421.rc1654387355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322421#discussion_r1654519396
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
> @@ -1,50 +1,152 @@
> [...]
>      ldflags+=" -X \"github.com/letsencrypt/boulder/core.BuildTime=$(date -u -d @0)\""
>    '';
>  
>    preCheck = ''
>      # Test all targets.
>      unset subPackages
>  
> +    # Skip tests that fail.

After giving it some thought, @azahi, I think maintainability here is more important than skipping tests instead of removing them.

I went ahead and removed commit  https://github.com/NixOS/nixpkgs/commit/cc2ad6e42585c1ad75193ce95ce37f7d0bdd3064 from this PR that introduced skipping tests.

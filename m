From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ugm: init at 1.4.0
Date: Fri, 09 Feb 2024 12:00:30 +0000
Message-ID: <287467.rc1484230480@nixpkgs.nixlore.dev>
In-Reply-To: <287467.rc1484208579@nixpkgs.nixlore.dev>
References: <287467@nixpkgs.nixlore.dev> <287467.rc1484208579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287467#discussion_r1484230480
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugm/package.nix b/pkgs/by-name/ug/ugm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-Co8JN0WEc1I08My9m7iyAshtEO4aszN8/sCvoGFJv2A=";
> +  };
> +
> +  vendorHash = "sha256-34D9fQnmKnOyUqshduLmFiVgcVKi7mDKBs3X5ZQxsuw=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # Fix unaligned table when running this program under a CJK environment

This environment variable is necessary for those who work with locale set to zh_CN.UTF-8 or jp_JP.UTF-8, e.g. to prevent broken table outputs. For users who aren't in such environments, this variable is likely to have no impact, since CJK characters rarely appear in their environment. In addition, users and group information almost never contains CJK characters.

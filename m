From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Fri, 06 Jun 2025 01:27:02 +0000
Message-ID: <414346.rc2131267821@nixpkgs.nixlore.dev>
In-Reply-To: <414346.rc2130622591@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.rc2130622591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2131267821
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14552,6 +14552,8 @@ with pkgs;
>      electron = electron_34;
>    };
>  
> +  wikiman-sources = wikiman.sources;

I think the recommended way to do that nowadays is not to pollute `all-packages` even further and create `pkgs/by-name/wikiman-sources/package.nix` with something like `{ wikiman }: wikiman.sources`... it's a weird way to me but I've seen other people suggest that in other reviews so there you go

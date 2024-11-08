From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Fri, 08 Nov 2024 21:14:34 +0000
Message-ID: <303865.rc1835063600@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1799270984@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1799270984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1835063600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      terminal = false;
> +      comment = meta.description;
> +    })
> +  ];
> +
> +  preInstall = ''
> +    makeWrapperArgs+=(
> +      --suffix PATH : ${binPath}

I would recommend to not hack around the formatting by moving things into let ins and similar.

I would suffix it to always prefer local available tools or git with more functions or scripts around xdg-open for other environment.

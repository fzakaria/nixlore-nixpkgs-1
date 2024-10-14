From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Mon, 14 Oct 2024 12:28:01 +0000
Message-ID: <303865.rc1799412900@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1799270984@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1799270984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1799412900
X-GitHub-Login: TomaSajt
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

nixfmt splits this into multiple lines, that's why I extracted it. It doesn't look terrible as a multiline, but it's not pretty.
If you think it's better I can move the `let in` above the wrapping logic.

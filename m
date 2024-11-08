From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Fri, 08 Nov 2024 23:10:43 +0000
Message-ID: <303865.rc1835143229@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1799270984@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1799270984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1835143229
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

Thanks for the feedback.
I don't completely agree with not having formatting hacks: having a multi-line expression interpolated into a multi-line string is a bit difficult to parse with your head. Though in this case it's not unreadable, so I went with it.

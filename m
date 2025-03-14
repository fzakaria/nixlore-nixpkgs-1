From: "AaronVerDow" <AaronVerDow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camset: init at 0-unstable-2023-05-20
Date: Fri, 14 Mar 2025 18:35:53 +0000
Message-ID: <380744.rc1996093777@nixpkgs.nixlore.dev>
In-Reply-To: <380744.rc1992378583@nixpkgs.nixlore.dev>
References: <380744@nixpkgs.nixlore.dev> <380744.rc1992378583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380744#discussion_r1996093777
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camset/package.nix b/pkgs/by-name/ca/camset/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    opencv-python
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ v4l-utils ]})

Updated

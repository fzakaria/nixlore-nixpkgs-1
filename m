From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Sat, 23 Mar 2024 21:56:41 +0000
Message-ID: <290113.rc1536698034@nixpkgs.nixlore.dev>
In-Reply-To: <290113.patch.0fee8b9f9f6f@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.patch.0fee8b9f9f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1536698034
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "--with-libssl=yes"
> +    "--disable-gui"
> +  ];
> +
> +  buildPhase = ''
> +    make
> +  '';
> +  postBuild = ''

`postBuild` is not being called because `buildPhase` is overwritten

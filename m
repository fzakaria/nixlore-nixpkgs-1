From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-critic: init at 0.11.0
Date: Thu, 04 Jan 2024 22:54:05 +0000
Message-ID: <278450.rc1442332494@nixpkgs.nixlore.dev>
In-Reply-To: <278450.rc1441595510@nixpkgs.nixlore.dev>
References: <278450@nixpkgs.nixlore.dev> <278450.rc1441595510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278450#discussion_r1442332494
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-critic/package.nix b/pkgs/by-name/go/go-critic/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = go-critic;
> +      command = "gocritic version";
> +    };
> +    updateScript = nix-update-script { };

I though that `updateScript` was necessary for @r-ryantm to create update PRs 

I know python modules get `updateScript` set to something generic `/nix/store/irasc2pbrj3w69zqdpvdijv39v7j53ln-update-python-libraries.drv`  but for go modules, it seems to be not set.

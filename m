From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Thu, 02 Jan 2025 11:41:04 +0000
Message-ID: <356098.rc1900793976@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1900793976
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,172 @@
> [...]
> +            "--default-registry=${cfg.defaultRegistry}"
> +            "--address=${cfg.listenAddress}"
> +          ]
> +          (optionals cfg.behindProxy [ "--behind" ])
> +          (optionals useAllowImageList [ "--allow-image-list-from-file=${allowImageListFile}" ])
> +          (optionals useAllowImageList [ "--block-message=${cfg.blockMessage}" ])
> +          (optionals useBlockIPList [ "--block-ip-list-from-file=${blockIPListFile}" ])
> +          (optionals cfg.simpleAuth [ "--simple-auth" ])

```suggestion
          (optionals (cfg.simpleAuthUser != []) [ "--simple-auth" ])
```

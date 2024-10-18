From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 09:14:37 +0000
Message-ID: <341058.rc1806168094@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806168094
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -23,17 +41,16 @@ in
> [...]
> +      options.boot.isContainer = lib.mkOption {
> +        default = false;
> +        internal = true;
> +      };
>      }
>    ];
>  
> +  options.virtualisation.description = "The maximum disk space allocated to the runner in megabytes";

This can't be right. Declarations in `options` must be either individual options or nested attrsets of them. This is a string instead. It might not be accessed and therefore not be reported, but I'm not sure of that. Either way, this seems semantically wrong as well.

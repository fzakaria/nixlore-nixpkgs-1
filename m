From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/spotifyd: add package and credentialsFile options to module
Date: Thu, 10 Oct 2024 17:09:26 +0000
Message-ID: <342913.rc1795821057@nixpkgs.nixlore.dev>
In-Reply-To: <342913.patch.65429fea870f@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev> <342913.patch.65429fea870f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913#discussion_r1795821057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -78,6 +79,10 @@ in
>        }
>      ];
>  
> +    warnings = optionals (cachePath != defaultCachePath) [
> +      ''Changing the `cache_path` setting will not ensure that the service will have read/write permissions for that directory.''
> +    ];

I don't like that this warning will be displayed forever when the option is changed. IMO we should move this into the options description.

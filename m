From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Thu, 04 Jan 2024 03:40:31 +0000
Message-ID: <277620.rc1441252688@nixpkgs.nixlore.dev>
In-Reply-To: <277620.rc1441251901@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev> <277620.rc1441251901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#discussion_r1441252688
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1458,6 +1477,16 @@ in
>        }
>      ];
>  
> +    warnings = optional
> +      (with lib; with config.security.pam.sshAgentAuth;
> +        enable -> any (s: hasPrefix "%h" s || hasPrefix "~" s) authorizedKeysFiles)

If `enable` is false, then this condition is always true, which will trigger the warning.

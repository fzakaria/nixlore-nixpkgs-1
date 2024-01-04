From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Thu, 04 Jan 2024 10:55:21 +0000
Message-ID: <277620.rc1441607905@nixpkgs.nixlore.dev>
In-Reply-To: <277620.rc1441251901@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev> <277620.rc1441251901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#discussion_r1441607905
X-GitHub-Login: nicoonoclaste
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

Right.  Thanks, I'm not sure how I overlooked that... which probably means I would have kept looking for it for a while  :sweat_smile:

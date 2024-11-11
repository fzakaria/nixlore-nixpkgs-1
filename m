From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow origin url ending without slash
Date: Mon, 11 Nov 2024 17:53:01 +0000
Message-ID: <355216.rc1837021634@nixpkgs.nixlore.dev>
In-Reply-To: <355216.rc1837001628@nixpkgs.nixlore.dev>
References: <355216@nixpkgs.nixlore.dev> <355216.rc1837001628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355216#discussion_r1837021634
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -502,13 +502,13 @@ in
>                };
>  
>                originUrl = mkOption {
> -                description = "The origin URL of the service. OAuth2 redirects will only be allowed to sites under this origin. Must end with a slash.";
> +                description = "The redirect URL of the service. By default this needs to exactly match the OAuth2 redirect target. When disabling strict-redirect-uri kanidm will only match by origin.";

That's not true, this is only relevant when upgrading from 1.3 -> 1.4. Afterwards the setting can be disabled on each oauth2-resource-server as required. While I didn't yet personally encounter an application that requires this to be disabled, it might be a good option to have.

EDIT: I was wrong, I have misunderstood kanidm's changelog. There is indeed no way to disable it later.

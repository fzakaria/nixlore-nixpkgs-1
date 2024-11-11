From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow origin url ending without slash
Date: Mon, 11 Nov 2024 18:39:24 +0000
Message-ID: <355216.rc1837065340@nixpkgs.nixlore.dev>
In-Reply-To: <355216.rc1837001628@nixpkgs.nixlore.dev>
References: <355216@nixpkgs.nixlore.dev> <355216.rc1837001628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355216#discussion_r1837065340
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

No particular reason except that I just copied the attribute names kanidm [uses internally](https://github.com/kanidm/kanidm/blob/dfbcfa865fbaea6081a7a21135ccee34ed0ede87/proto/src/attribute.rs#L122-L123).

But I think redirect-url is definitely a more descriptive name for what it represents. I can change this to `redirectUrl` later if you like, and while we are at it we should maybe also change `originLanding` to `landingUrl`. But this will require an update to the provisioning application, too so I'll have to update that first.

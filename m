From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 13:45:43 +0000
Message-ID: <416148.rc2172083933@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172083933
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +    flags = {
> +      require_email_verification = false;
> +      disable_signup_without_invite = true;
> +      disable_user_create_org = true;
> +      allow_raw_resources = true;
> +      allow_base_domain_resources = true;
> +    };
> +  };

Looking at `readConfigFile.ts`, most of these are marked as `.optional()`, so no need to include them here.
```suggestion
  pangolinConf = {
    app.dashboard_url = "https://${cfg.dashboardDomain}";
    domains.default.base_domain = cfg.baseDomain;
    server.internal_hostname = "localhost";
    gerbil.base_endpoint = cfg.dashboardDomain;
    users.server_admin.email = cfg.letsEncryptEmail;
  };
```

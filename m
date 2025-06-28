From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 20:06:48 +0000
Message-ID: <416148.rc2173510971@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172083933@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172083933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173510971
X-GitHub-Login: jackrosenberg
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

yea, typo oops. Got it down to this :
```
  pangolinConf = {
    app = {
      dashboard_url = "https://${cfg.dashboardDomain}";
      log_level = "info";
      save_logs = false;
    };
    domains.default.base_domain = cfg.baseDomain;
    server = {
      external_port = cfg.settings.externalPort;
      internal_port = cfg.settings.internalPort;
      next_port = cfg.settings.nextPort;
      internal_hostname = "localhost";
      session_cookie_name = "p_session_token";
      resource_access_token_param = "p_token";
      resource_access_token_headers = {
        id = "P-Access-Token-Id";
        token = "P-Access-Token";
      };
      resource_session_request_param = "p_session_request";
    };
    traefik = {
      cert_resolver = "letsencrypt";
      http_entrypoint = "web";
      https_entrypoint = "websecure";
    };
    gerbil = {
      start_port = 51820;
      base_endpoint = cfg.dashboardDomain;
      block_size = 24;
      site_block_size = 30;
      subnet_group = "100.89.128.1/24";
      use_subdomain = true;
    };
    rate_limits.global = {
      window_minutes = 1;
      max_requests = 500;
    };
    users.server_admin.email = cfg.letsEncryptEmail;
  };
```

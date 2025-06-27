From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 27 Jun 2025 14:21:30 +0000
Message-ID: <416148.rc2172156979@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2172156979
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +      dashboardDomain = lib.mkOption {
> +        type = lib.types.str;
> +        default = "pangolin.${cfg.baseDomain}";
> +        defaultText = "pangolin.\${config.services.pangolin.baseDomain}";
> +        description = ''
> +          The domain where the application will be hosted. This is used for many things, including generating links. You can run Pangolin on a subdomain or root domain. Do not prefix with http or https.
> +        '';
> +        example = "pangolin.example.com";

```suggestion
        example = "reverse-proxy.example.com";
```
I'd like to show that the subdomain doesn't necessarily need to be named `pangolin`, otherwise the example is pretty redundant.

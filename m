From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Sun, 17 Aug 2025 10:23:12 +0000
Message-ID: <423275.rc2280820221@nixpkgs.nixlore.dev>
In-Reply-To: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2280820221
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,89 @@
> [...]
> +      description = "urlwatch - monitors webpages for you";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ cfg.package ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        DynamicUser = lib.mkDefault true;

```suggestion
        DynamicUser = true;
```
`lib.mkDefault` only needs to be used if there are other services that would touch this same setting. [Link](https://discourse.nixos.org/t/what-does-mkdefault-do-exactly/9028)

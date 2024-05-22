From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink: init at 1.1.1
Date: Wed, 22 May 2024 15:43:36 +0000
Message-ID: <313466.rc1610232193@nixpkgs.nixlore.dev>
In-Reply-To: <313466.patch.20fc095a1cfb@nixpkgs.nixlore.dev>
References: <313466@nixpkgs.nixlore.dev> <313466.patch.20fc095a1cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313466#discussion_r1610232193
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -0,0 +1,84 @@
> [...]
> +    global = cfg.settings;
> +    domains = cfg.domains;
> +  };
> +in
> +{
> +  options.services.oink = {
> +    enable = mkEnableOption "Oink, a dynamic DNS client for Porkbun";
> +    settings = {

Usually there would be some option to control the package used:
```suggestion
    package = mkPackageOption pkgs "oink";
    settings = {
```

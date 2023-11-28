From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Tue, 28 Nov 2023 11:42:26 +0000
Message-ID: <262133.rc1407631296@nixpkgs.nixlore.dev>
In-Reply-To: <262133.rc1398244452@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.rc1398244452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1407631296
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -1,33 +1,42 @@
> [...]
> -    environment.etc.screenrc.text = cfg.screenrc;
> -
> -    environment.systemPackages = [ pkgs.screen ];
> +  config = {
> +    # TODO: Added in 23.11, remove before 24.05
> +    assertions = [
> +      {
> +        assertion = cfg.screenrc != null -> cfg.enable;

I'm confused about the intent behind this. I can't see the connection between which version you used to create your nixos install and whether to generate the screenrc. AFAIK, this is stateless.

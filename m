From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Tue, 05 Dec 2023 02:03:55 +0000
Message-ID: <262133.rc1414752360@nixpkgs.nixlore.dev>
In-Reply-To: <262133.rc1414506281@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.rc1414506281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1414752360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -1,33 +1,41 @@
> [...]
> -    environment.systemPackages = [ pkgs.screen ];
> +  config = {
> +    # TODO: Added in 24.05, remove before 24.11
> +    assertions = [
> +      {
> +        assertion = cfg.screenrc != null -> cfg.enable;
> +        message = "`programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true";
> +      }

Switching it to a warning would allow people to disable screen while not being forced to clear their screenrc setting. I think that's better.

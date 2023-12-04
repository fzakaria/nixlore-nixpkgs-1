From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Mon, 04 Dec 2023 22:09:06 +0000
Message-ID: <262133.rc1414565844@nixpkgs.nixlore.dev>
In-Reply-To: <262133.rc1414506281@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.rc1414506281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1414565844
X-GitHub-Login: h7x4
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

Sure, that makes sense.

I grepped through nixpkgs and only found one reference to screenrc made in the weechat docs though, so I don't think it should be a big deal. I think it is important that the user is notified that the screenrc they configured in a previous nixos version isn't going to realise without enabling the module.

Would you be fine with switching out `assertions` for `warnings`?

From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 15 Mar 2025 15:44:14 +0000
Message-ID: <388939.rc1996980659@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r1996980659
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,926 @@
> [...]
> +      type = types.int;
> +      default = 1;
> +      description = "Number of workers to handle incoming and outgoing e-mail, to increase if you process lots of e-mails.";
> +    };
> +
> +    # All postal config is exposed here, except secrets and postalStaticConfig attributes (declared above)
> +    # https://github.com/postalserver/postal/blob/main/doc/config/yaml.yml
> +    config = {

Could you transform this to a `types.submodule` and rename it settings, in order to align it with [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). This also allows user to specify config keys without them first being added as a module option.

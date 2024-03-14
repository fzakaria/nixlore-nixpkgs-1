From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Thu, 14 Mar 2024 15:12:32 +0000
Message-ID: <292872.rc1525054978@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1521412188@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1521412188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1525054978
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lomiri.nix b/nixos/modules/programs/lomiri.nix
> @@ -0,0 +1,160 @@
> [...]
> +      before = [ "lomiri-url-dispatcher.service" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${pkgs.lomiri.lomiri-url-dispatcher}/libexec/lomiri-url-dispatcher/lomiri-update-directory /run/current-system/sw/share/lomiri-url-dispatcher/urls/";
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [

Please add references when you say stuff like this. If I was already aware of what the "new syntax" was then I wouldn't be submitting it like this.

The syntax of `systemd.tmpfiles.rules` itself didn't change, so I'm *assuming* you're referring to (linking these here for when I have time to rewrite it):

- new option for specifying tmpfile rules: https://github.com/NixOS/nixpkgs/pull/262731
- example migration to new API: https://github.com/NixOS/nixpkgs/pull/280373

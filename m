From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Wed, 13 Mar 2024 20:08:34 +0000
Message-ID: <290485.rc1523853379@nixpkgs.nixlore.dev>
In-Reply-To: <290485.rc1522680566@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.rc1522680566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1523853379
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -144,8 +144,8 @@ let
>    ''
>    +
>    (lib.optionalString (cfg.guiPasswordFile != null) ''
> -     pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}")
> -     curl -X PATCH --variable '%pw_bcrypt' --expand-json '{ "password": "{{pw_bcrypt}}" }' ${curlAddressArgs "/rest/config/gui"}
> +     ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" >$RUNTIME_DIRECTORY/password_bcrypt

I checked the implementation of `mkpasswd` and it only reads the first line of the input (file) _excluding_ the line terminator. (So not stripping the newline before passing the input to mkpasswd is fine.)

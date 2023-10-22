From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 13:16:44 +0000
Message-ID: <262731.rc1367904572@nixpkgs.nixlore.dev>
In-Reply-To: <262731.rc1367895332@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.rc1367895332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367904572
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -100,6 +155,18 @@ in
> [...]
> +        ${concatMapStrings (namespace:
> +          concatMapStrings (path:
> +            concatMapStrings (entry: ''
> +              echo "${entry.type} ${path} ${entry.mode} ${entry.user} ${entry.group} ${entry.age} ${entry.argument}" >> nixos-${namespace}.conf
> +            '') (attrValues cfg.settings.${namespace}.${path}))
> +          (attrNames cfg.settings.${namespace})
> +        ) (attrNames cfg.settings)}
> +      '')

I can try to rework it to that. basically I just copied the code from above and extended it a bit until it worked.

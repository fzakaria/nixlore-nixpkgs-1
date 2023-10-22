From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 12:09:45 +0000
Message-ID: <262731.rc1367894061@nixpkgs.nixlore.dev>
In-Reply-To: <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367894061
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -100,6 +155,18 @@ in
> [...]
> +      (pkgs.runCommand "systemd-extra-tmpfiles" {} ''
> +        mkdir -p $out/lib/tmpfiles.d
> +        cd $out/lib/tmpfiles.d
> +
> +        ${concatMapStrings (namespace:
> +          concatMapStrings (path:
> +            concatMapStrings (entry: ''
> +              echo "${entry.type} ${path} ${entry.mode} ${entry.user} ${entry.group} ${entry.age} ${entry.argument}" >> nixos-${namespace}.conf

This should probably be `10-nixos-${namespace}.conf` to make sure it runs first?

or `99` for last. we need to make some decision here.

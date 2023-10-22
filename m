From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 21:30:52 +0000
Message-ID: <262731.rc1367972583@nixpkgs.nixlore.dev>
In-Reply-To: <262731.rc1367894061@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.rc1367894061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367972583
X-GitHub-Login: nikstur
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

We should honestly leave this to the user, so `"${namespace}.conf"`. The the user can decide for themselves whether they need priority over other settings or not. This is also in line with what we do with many other systemd tools in Nixpkgs.

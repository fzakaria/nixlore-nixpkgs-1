From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 20:36:47 +0000
Message-ID: <262731.rc1367965981@nixpkgs.nixlore.dev>
In-Reply-To: <262731.rc1367895915@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.rc1367895915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367965981
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -100,6 +153,18 @@ in
> [...]
> +      (pkgs.runCommand "systemd-extra-tmpfiles" {} ''
> +        mkdir -p $out/lib/tmpfiles.d
> +        cd $out/lib/tmpfiles.d
> +
> +        ${concatMapStrings (namespace:
> +          concatMapStrings (path:
> +            concatMapStrings (entry: ''
> +              echo "${entry.type} ${path} ${entry.mode} ${entry.user} ${entry.group} ${entry.age} ${entry.argument}" >> nixos-${namespace}.conf

https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html

> Fields may contain C-style escapes. With the exception of the seventh field (the "argument") all fields may be enclosed in quotes. Note that any whitespace found in the line after the beginning of the argument field will be considered part of the argument field. To begin the argument field with a whitespace character, use C-style escapes (e.g. "\x20").

ok so we should quote all fields except the last one, `argument`

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Wed, 10 Sep 2025 13:31:09 +0000
Message-ID: <345899.rc2336779580@nixpkgs.nixlore.dev>
In-Reply-To: <345899.patch.0723718d8ab7@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev> <345899.patch.0723718d8ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#discussion_r2336779580
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-container/package.nix b/pkgs/by-name/ni/nixos-container/package.nix
> @@ -15,8 +16,9 @@ replaceVarsWith {
>    src = ./nixos-container.pl;
>  
>    replacements = {
> -    perl = perl.withPackages (p: [ p.FileSlurp ]);
> +    perl = perl.withPackages (p: [ p.FileSlurp p.IPCRun ]);
>      su = "${shadow.su}/bin/su";
> +    lib = "${path + "/lib"}";

I know that this kinda sucks, open for better ideas (I need `versionAtLeast` since Perl's version libraries fail to parse stuff like `25.11pre-git`).

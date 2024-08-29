From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:52:47 +0000
Message-ID: <338223.rc1736713251@nixpkgs.nixlore.dev>
In-Reply-To: <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736713251
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
> @@ -1,9 +1,9 @@
> -{ runCommand, openssh }:
> +{ lib, runCommand, openssh }:
>  
>  runCommand "ssh-copy-id-${openssh.version}" {
>    meta = openssh.meta // {
>      description = "Tool to copy SSH public keys to a remote machine";
> -    priority = (openssh.meta.priority or 0) - 1;
> +    priority = (openssh.meta.priority or lib.meta.defaultPriority) - 1;

this priority is now 4 instead of -1

From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openafsServer: give users the possibility of specifying privileged administrators declaratively
Date: Sun, 25 Aug 2024 06:42:35 +0000
Message-ID: <336793.rc1730261604@nixpkgs.nixlore.dev>
In-Reply-To: <336793.rc1730200145@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev> <336793.rc1730200145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793#discussion_r1730261604
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -250,6 +250,27 @@ in {
> [...]
> +          deletes any pre-existing content from
> +          {file}`/etc/openafs/server/UserList` on server startup. Further
> +          changes to the list of privileged administrators via the {command}`bos
> +          adduser` and {command}`bos removeuser` commands will also be discarded
> +          at the next startup.
> +          :::
> +        '';
> +        example = literalExpression ''[ "root.admin" ]'';

Thank you, I'm still trying to wrap my head around the new documentation best practices. It's been ages since I last contributed an option.

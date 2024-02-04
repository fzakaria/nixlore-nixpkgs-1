From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_15: init at 15.2.2, teleport_12: remove
Date: Sun, 04 Feb 2024 19:18:01 +0000
Message-ID: <285922.rc1477424499@nixpkgs.nixlore.dev>
In-Reply-To: <285922.patch.3b16464200ab@nixpkgs.nixlore.dev>
References: <285922@nixpkgs.nixlore.dev> <285922.patch.3b16464200ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285922#discussion_r1477424499
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -154,7 +182,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";
>      homepage = "https://goteleport.com/";
> -    license = licenses.asl20;
> +    license = if lib.versionAtLeast version "15" then licenses.agpl3Plus else licenses.asl20;

Teleport changed the license to AGPLv3 (or later) staring with version 15. https://goteleport.com/blog/teleport-oss-switches-to-agpl-v3/

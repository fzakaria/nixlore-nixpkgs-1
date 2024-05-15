From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmpuff: add runtime dependencies
Date: Wed, 15 May 2024 09:40:44 +0000
Message-ID: <311621.rc1601314302@nixpkgs.nixlore.dev>
In-Reply-To: <311621.rc1600196490@nixpkgs.nixlore.dev>
References: <311621@nixpkgs.nixlore.dev> <311621.rc1600196490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311621#discussion_r1601314302
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/scmpuff/default.nix b/pkgs/applications/version-management/scmpuff/default.nix
> @@ -20,6 +20,11 @@ buildGoModule rec {
>      command = "scmpuff version";
>    };
>  
> +  propagatedUserEnvPkgs = [

It should work, as the spawned process will inherit environment variables. You can also try substitution anyway. Propagating doesn't seem to be that popular in this area...

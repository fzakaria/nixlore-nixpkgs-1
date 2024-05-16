From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmpuff: add runtime dependencies
Date: Thu, 16 May 2024 16:47:05 +0000
Message-ID: <311621.rc1603719263@nixpkgs.nixlore.dev>
In-Reply-To: <311621.rc1600196490@nixpkgs.nixlore.dev>
References: <311621@nixpkgs.nixlore.dev> <311621.rc1600196490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311621#discussion_r1603719263
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/scmpuff/default.nix b/pkgs/applications/version-management/scmpuff/default.nix
> @@ -20,6 +20,11 @@ buildGoModule rec {
>      command = "scmpuff version";
>    };
>  
> +  propagatedUserEnvPkgs = [

> It should work, as the spawned process will inherit environment variables. You can also try substitution anyway. Propagating doesn't seem to be that popular in this area...

Sorry for mistake. `which` is used in the shell integration, so `which` is actully not a dependencie of scmpuff. It should be install when shell integration is loaded. This is not a problem of packaging. I'm very sorry for making a mistake.

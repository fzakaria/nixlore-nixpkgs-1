From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmpuff: add runtime dependencies
Date: Tue, 14 May 2024 15:30:14 +0000
Message-ID: <311621.rc1600247900@nixpkgs.nixlore.dev>
In-Reply-To: <311621.rc1600196490@nixpkgs.nixlore.dev>
References: <311621@nixpkgs.nixlore.dev> <311621.rc1600196490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311621#discussion_r1600247900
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

> Would be better to use wrapProgram to add PATH.

`which` is used in a shell script but not a executable, so it may not work when using `wrapProgram`.

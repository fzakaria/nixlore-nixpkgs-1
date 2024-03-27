From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slstatus: add updateScript
Date: Wed, 27 Mar 2024 07:49:10 +0000
Message-ID: <298801.rc1540613395@nixpkgs.nixlore.dev>
In-Reply-To: <298801.patch.5d01818055ca@nixpkgs.nixlore.dev>
References: <298801@nixpkgs.nixlore.dev> <298801.patch.5d01818055ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298801#discussion_r1540613395
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
> @@ -36,6 +38,10 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  passthru.updateScript = gitUpdater {
> +    url = "git://git.suckless.org/slstatus";

You could use the same URL as given to the `fetchgit` command above, maybe extracting it into a variable and using it at both places.

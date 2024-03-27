From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slstatus: add updateScript
Date: Wed, 27 Mar 2024 15:27:21 +0000
Message-ID: <298801.rc1541342291@nixpkgs.nixlore.dev>
In-Reply-To: <298801.rc1540613395@nixpkgs.nixlore.dev>
References: <298801@nixpkgs.nixlore.dev> <298801.rc1540613395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298801#discussion_r1541342291
X-GitHub-Login: Qusic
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

updated! just tested and this attr is not necessary. the script can pick up `src.url` as fallback
https://github.com/NixOS/nixpkgs/blob/657a5742c931f5fe5870d7e890e1a0b84581f377/pkgs/common-updater/scripts/list-git-tags#L41-L46

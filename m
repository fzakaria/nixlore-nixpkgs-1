From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Sun, 10 Mar 2024 15:46:29 +0000
Message-ID: <294329.rc1518884555@nixpkgs.nixlore.dev>
In-Reply-To: <294329.patch.a985714a57c5@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev> <294329.patch.a985714a57c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#discussion_r1518884555
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -103,7 +104,7 @@ stdenvNoCC.mkDerivation {
>  
>    inherit preferLocalBuild meta allowedRequisites;
>  
> -  passthru = {
> +  passthru = passthru // {

Who wins in the case of setting gitRepoUrl?

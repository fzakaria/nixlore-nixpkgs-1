From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Sun, 10 Mar 2024 17:33:07 +0000
Message-ID: <294329.rc1518904514@nixpkgs.nixlore.dev>
In-Reply-To: <294329.rc1518884555@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev> <294329.rc1518884555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#discussion_r1518904514
X-GitHub-Login: ShamrockLee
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

I don't think it's even reasonable to `passthru` `gitRepoUrl`. Nevertheless, let's give users the choice to do so.

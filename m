From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: unstable-2022-08-05 -> 0-unstable-2024-06-23, adopt
Date: Fri, 05 Jul 2024 08:50:11 +0000
Message-ID: <324608.rc1666531430@nixpkgs.nixlore.dev>
In-Reply-To: <324608.patch.a345e796b363@nixpkgs.nixlore.dev>
References: <324608@nixpkgs.nixlore.dev> <324608.patch.a345e796b363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324608#discussion_r1666531430
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/silice/default.nix b/pkgs/development/compilers/silice/default.nix
> @@ -78,10 +95,16 @@ stdenv.mkDerivation rec {
>        pipeline_sort = testProject "pipeline_sort";
>      };
>  
> -  meta = with lib; {
> +  passthru.updateScript = unstableGitUpdater { };

Does this updater still output versions prefixed with "unstable"? If so maybe we should consider not prefixing "0-"

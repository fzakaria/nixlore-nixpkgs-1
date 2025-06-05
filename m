From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport release-25.05] jenkins: 2.504.1 -> 2.504.2
Date: Thu, 05 Jun 2025 23:29:49 +0000
Message-ID: <414372.rc2130912155@nixpkgs.nixlore.dev>
In-Reply-To: <414372.rc2130902034@nixpkgs.nixlore.dev>
References: <414372@nixpkgs.nixlore.dev> <414372.rc2130902034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414372#discussion_r2130912155
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
> @@ -16,13 +16,13 @@
>    curl,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "jenkins";
> -  version = "2.504.1";
> +  version = "2.504.2";

Shadowed? What do you mean?

Background is I have added finalAttrs on master, but this wasn't backported which is why automatic backports of version bumps fail. #410016

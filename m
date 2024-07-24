From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube: use overrided youtube-dl in moviepy
Date: Wed, 24 Jul 2024 22:15:18 +0000
Message-ID: <328492.rc1690522853@nixpkgs.nixlore.dev>
In-Reply-To: <328492.patch.b9c0744f9ced@nixpkgs.nixlore.dev>
References: <328492@nixpkgs.nixlore.dev> <328492.patch.b9c0744f9ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328492#discussion_r1690522853
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/tartube/default.nix b/pkgs/applications/video/tartube/default.nix
> @@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
>    strictDeps = false;
>  
>    propagatedBuildInputs = with python3Packages; [
> -    moviepy
> +    (moviepy.override { inherit youtube-dl; })

this will not work if https://github.com/NixOS/nixpkgs/pull/328432 gets merged

I think it would be better to fix moviepy itself

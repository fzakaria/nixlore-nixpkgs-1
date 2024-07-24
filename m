From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube: use overrided youtube-dl in moviepy
Date: Wed, 24 Jul 2024 22:24:36 +0000
Message-ID: <328492.rc1690528606@nixpkgs.nixlore.dev>
In-Reply-To: <328492.rc1690522853@nixpkgs.nixlore.dev>
References: <328492@nixpkgs.nixlore.dev> <328492.rc1690522853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328492#discussion_r1690528606
X-GitHub-Login: AveryanAlex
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

#328418 doesn't really work at this moment.
BTW I think the best solution is to completely replace toutube-dl with yt-dlp in nixpkgs.

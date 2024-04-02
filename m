From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix for pyparsing 3.1.2
Date: Tue, 02 Apr 2024 11:05:24 +0000
Message-ID: <300887.rc1547639491@nixpkgs.nixlore.dev>
In-Reply-To: <300887.patch.cf17476c02dd@nixpkgs.nixlore.dev>
References: <300887@nixpkgs.nixlore.dev> <300887.patch.cf17476c02dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300887#discussion_r1547639491
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
> @@ -43,6 +39,11 @@ python3.pkgs.buildPythonApplication rec {
>        --replace share/pixmaps share/icons
>    '';
>  
> +  buildInputs = [
> +    qtbase
> +    qtwayland
> +  ];

Why do we need these now? I think we should have always included `qtbase`, but `qtwayland`?

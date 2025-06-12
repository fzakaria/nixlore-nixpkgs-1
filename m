From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Thu, 12 Jun 2025 21:02:36 +0000
Message-ID: <416213.rc2143654117@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143639022@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143639022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2143654117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
> @@ -44,7 +44,10 @@ python3Packages.buildPythonApplication rec {
>      writableTmpDirAsHomeHook
>    ];
>  
> -  pytestFlagsArray = [ "-r fEs" ];
> +  pytestFlags = [
> +    # -r fEs
> +    "-rfEs"
> +  ];

Wow, that is a horrible mix of short-opt and argument.

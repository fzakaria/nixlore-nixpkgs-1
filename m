From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Thu, 12 Jun 2025 22:40:28 +0000
Message-ID: <416213.rc2143767912@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143639022@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143639022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2143767912
X-GitHub-Login: ShamrockLee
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

> It took me a bit to realize what the comment tries to explain. I think some words would be better, e.g.:
> 
> ```
> # This is the same as:
> #   -r fEs
> ```
> 
> or so?

That sounds a lot better.

Applied.

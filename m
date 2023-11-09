From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] persepolis: ZHF: fix build and runtime errors on darwin
Date: Thu, 09 Nov 2023 19:27:12 +0000
Message-ID: <266050.rc1388490864@nixpkgs.nixlore.dev>
In-Reply-To: <266050.rc1388332750@nixpkgs.nixlore.dev>
References: <266050@nixpkgs.nixlore.dev> <266050.rc1388332750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266050#discussion_r1388490864
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -26,10 +30,25 @@ buildPythonApplication rec {
> [...]
>  
> -  preBuild=''
> +  preBuild=
> +  # Make setup automatic
> +  ''
>      substituteInPlace setup.py --replace "answer = input(" "answer = 'y'#"
> +  '' +
> +  # Replace abandoned youtube-dl with maintined for yt-dlp. Fixes https://github.com/persepolisdm/persepolis/issues/930,

Ah that's a typo, I wanted to write "maintained fork" to signify that yt-dlp is completely compatible with youtube-dl. Should I just fix the typo or is that too much info in this location?

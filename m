From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: fix deprecation warning and add darwin compatibility
Date: Mon, 20 Nov 2023 08:37:43 +0000
Message-ID: <268420.rc1398813588@nixpkgs.nixlore.dev>
In-Reply-To: <268420.patch.3f18b3cf10ae@nixpkgs.nixlore.dev>
References: <268420@nixpkgs.nixlore.dev> <268420.patch.3f18b3cf10ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268420#discussion_r1398813588
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -21,11 +21,9 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
>      # Required to allow pastebinit 1.5 to run on Python 3.8
> -    (fetchpatch {
> -      name = "use-distro-module.patch";
> -      url = "https://bazaar.launchpad.net/~arnouten/pastebinit/python38/diff/264?context=3";
> -      sha256 = "1gp5inp4xald65xbb7fc5aqq5s2fhw464niwjjja9anqyp3zhawj";
> -    })
> +    ./use-distro-module.patch

I see this patch needed to be updated, thanks for doing that. Have you also submitted this improvement upstream?

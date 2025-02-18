From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Tue, 18 Feb 2025 08:34:44 +0000
Message-ID: <382967.rc1959286534@nixpkgs.nixlore.dev>
In-Reply-To: <382967.rc1959092977@nixpkgs.nixlore.dev>
References: <382967@nixpkgs.nixlore.dev> <382967.rc1959092977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382967#discussion_r1959286534
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -140,14 +140,14 @@ let
>      src = fetchFromGitHub {
>        owner = "opencv";
>        repo = "opencv_3rdparty";
> -      rev = "0cc4aa06bf2bef4b05d237c69a5a96b9cd0cb85a";
> -      hash = "sha256-/kHivOgCkY9YdcRRaVgytXal3ChE9xFfGAB0CfFO5ec=";
> +      rev = if effectiveStdenv.hostPlatform.isDarwin then "0cc4aa06bf2bef4b05d237c69a5a96b9cd0cb85a" else "7f55c0c26be418d494615afca15218566775c725";
> +      hash = if effectiveStdenv.hostPlatform.isDarwin then "sha256-/kHivOgCkY9YdcRRaVgytXal3ChE9xFfGAB0CfFO5ec=" else "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";

No absolutely not, sorry for that.

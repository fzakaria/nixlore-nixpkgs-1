From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: disable version check
Date: Tue, 20 Feb 2024 22:21:48 +0000
Message-ID: <290246.rc1496610203@nixpkgs.nixlore.dev>
In-Reply-To: <290246.rc1496586888@nixpkgs.nixlore.dev>
References: <290246@nixpkgs.nixlore.dev> <290246.rc1496586888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290246#discussion_r1496610203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
> @@ -41,6 +41,7 @@ with python3Packages; buildPythonApplication rec {
>        hash = "sha256-yq+/QHCkhAkFND11MbKFiiWT3oF1cHhgWj5JkYjwuY0=";
>        revert = true;
>      })
> +    ./disable-version-check.patch

I always find substituteInPlace to be lacking for dropping entirely lines, that's why I fall back to sed in these cases. No hard opinion on the matter.

From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: disable version check
Date: Tue, 20 Feb 2024 22:18:43 +0000
Message-ID: <290246.rc1496605941@nixpkgs.nixlore.dev>
In-Reply-To: <290246.rc1496586888@nixpkgs.nixlore.dev>
References: <290246@nixpkgs.nixlore.dev> <290246.rc1496586888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290246#discussion_r1496605941
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
> @@ -41,6 +41,7 @@ with python3Packages; buildPythonApplication rec {
>        hash = "sha256-yq+/QHCkhAkFND11MbKFiiWT3oF1cHhgWj5JkYjwuY0=";
>        revert = true;
>      })
> +    ./disable-version-check.patch

that was actually the solution of @adisbladis in https://github.com/NixOS/nixpkgs/pull/232356 , more specifically: `     substituteInPlace platformio/maintenance.py --replace '    check_platformio_upgrade()' ""`
I think this is probably make less issues in the long run

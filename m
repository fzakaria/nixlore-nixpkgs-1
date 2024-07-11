From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Thu, 11 Jul 2024 19:51:32 +0000
Message-ID: <316362.rc1674586973@nixpkgs.nixlore.dev>
In-Reply-To: <316362.rc1674555432@nixpkgs.nixlore.dev>
References: <316362@nixpkgs.nixlore.dev> <316362.rc1674555432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362#discussion_r1674586973
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh
> @@ -0,0 +1,110 @@
> +@shell@

I could certainly go further: in one of my projects somewhere, I've written a [`createShellScript`](https://github.com/Smaug123/flake-shell-script/blob/05cc0582a193d3b42b6b4e64c6ec7a9bca4bb3c5/flake.nix#L6) which does substitutions and then runs Shellcheck against the result post-substitution. That would be the gold standard, although fixing errors under that workflow *with the shell script template as an inline Nix string* would still be more annoying vs fixing errors under that workflow *with the shell script template in a separate .sh file*.

From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: split fetch-deps script to new file
Date: Thu, 11 Jul 2024 19:48:11 +0000
Message-ID: <316362.rc1674579729@nixpkgs.nixlore.dev>
In-Reply-To: <316362.rc1674555432@nixpkgs.nixlore.dev>
References: <316362@nixpkgs.nixlore.dev> <316362.rc1674555432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316362#discussion_r1674579729
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetchDeps.sh
> @@ -0,0 +1,110 @@
> +@shell@

Yep, stage-1-init.sh contains a whole bunch of Shellcheck errors, the first of which is the invalid hashbang. (Most of those errors look legit: unquoted interpolations, `cd`s that can silently fail, unused variables, `read` which mangles backslashes, etc.)

I've (hopefully) carefully phrased the substitutions so that they are all "valid Bash" both before and after substitution. I consider it a bug in this PR if any of them are invalid. (There are nine Shellcheck errors in fetch-deps.sh, all of which would have been errors before this PR except that it was all hidden within a Nix string; none of the errors are related to the substitutions.)

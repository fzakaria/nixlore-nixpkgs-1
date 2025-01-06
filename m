From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 19:05:55 +0000
Message-ID: <371337.rc1904530773@nixpkgs.nixlore.dev>
In-Reply-To: <371337.rc1904505321@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.rc1904505321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1904530773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -35,7 +35,28 @@ echo "testBuildFailure: Original builder produced exit code: $r"
>  # -----------------------------------------
>  # Write the build log to the default output
>  #
> -# # from stdenv setup.sh
> +# # based on stdenv setup.sh

The question: What exactly will come after the original builder has already been run and we finish the `expect-failure.sh` script? Nothing anymore, right? So why would sourcing stdenv/setup hurt at this stage?

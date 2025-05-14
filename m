From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 18:17:56 +0000
Message-ID: <406825.rc2089496608@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088207528@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088207528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089496608
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,127 @@
> [...]
> +  quickTest ? false,
> +}:
> +
> +let
> +  # no point in pulling in another builder for this
> +  abortSource = runCommand "dont-use-nix-path-in-nixpkgs.nix" { } ''
> +    echo 'builtins.abort "Illegal use of <nixpkgs> in Nixpkgs"' > "$out"
> +  '';

lol, thanks!

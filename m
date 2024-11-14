From: "andrew-myer" <andrew-myer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.74.0 -> 1.104.0
Date: Thu, 14 Nov 2024 20:31:46 +0000
Message-ID: <355763.rc1842853169@nixpkgs.nixlore.dev>
In-Reply-To: <355763.rc1842239910@nixpkgs.nixlore.dev>
References: <355763@nixpkgs.nixlore.dev> <355763.rc1842239910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355763#discussion_r1842853169
X-GitHub-Login: andrew-myer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
> @@ -108,11 +114,6 @@ buildPythonPackage rec {
>      # tests need access to `semgrep-core`
>      export OLD_PATH="$PATH"
>      export PATH="$PATH:${semgrepBinPath}"
> -
> -    # we're in cli
> -    # replace old semgrep with wrapped one
> -    rm ./bin/semgrep
> -    ln -s $out/bin/semgrep ./bin/semgrep

Yeah, the `preCheck` was failing because there is no `./bin` directory or `./bin/semgrep` file but `$out/bin/semgrep` is still being built.

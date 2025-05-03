From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transitions: disable broken test on darwin
Date: Sat, 03 May 2025 17:19:55 +0000
Message-ID: <403532.rc2072433113@nixpkgs.nixlore.dev>
In-Reply-To: <403532.rc2072321570@nixpkgs.nixlore.dev>
References: <403532@nixpkgs.nixlore.dev> <403532.rc2072321570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403532#discussion_r2072433113
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transitions/default.nix b/pkgs/development/python-modules/transitions/default.nix
> @@ -50,6 +50,9 @@ buildPythonPackage rec {
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # Upstream issue https://github.com/pygraphviz/pygraphviz/issues/441
>        "test_binary_stream"
> +
> +      # sleep is not accurate on Darwin
> +      "test_timeout_callbacks"

Yes, it's checking execution time against a set value and fails if the machine is running slowly. It appeared in the x86-darwin Hydra build since those boxes are *slammed*.

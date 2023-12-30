From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Sat, 30 Dec 2023 00:26:56 +0000
Message-ID: <277394.rc1438447416@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437950187@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437950187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438447416
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/naked/default.nix b/pkgs/development/python-modules/naked/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  postPatch = ''
> +  rm tests/test_NETWORK* -rf # no internet in sandbox
> +
> +  # TODO: disable only specific broken tests
> +  rm tests/test_SYSTEM.py
> +  rm tests/test_TYPES.py
> +  rm tests/test_SHELL.py

done, disabling those broken tests were a bit tricky but I got that

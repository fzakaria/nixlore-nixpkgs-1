From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 15:28:50 +0000
Message-ID: <277394.rc1438303863@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437950187@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437950187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438303863
X-GitHub-Login: natsukium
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

pytest supports unittest. https://docs.pytest.org/en/7.4.x/#id1

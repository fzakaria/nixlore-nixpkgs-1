From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Thu, 08 Aug 2024 00:42:58 +0000
Message-ID: <333086.rc1708241457@nixpkgs.nixlore.dev>
In-Reply-To: <333086.patch.851c274158c0@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev> <333086.patch.851c274158c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#discussion_r1708241457
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/senf/default.nix b/pkgs/development/python-modules/senf/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hypothesis
> +  ];
> +
> +  pytestFlagsArray = [
> +    # Both don't work even with HOME specified...
> +    "--deselect=tests/test_api.py::test_getuserdir"
> +    "--deselect=tests/test_api.py::test_expanduser_user"
> +  ];

Please use `disabledTests` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook

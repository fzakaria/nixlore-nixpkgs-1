From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.libbs: init at 2.8.0
Date: Sun, 16 Feb 2025 21:51:40 +0000
Message-ID: <369305.rc1957422611@nixpkgs.nixlore.dev>
In-Reply-To: <369305.patch.38b3aba4b145@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev> <369305.patch.38b3aba4b145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305#discussion_r1957422611
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jfx-bridge/default.nix b/pkgs/development/python-modules/jfx-bridge/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    # known to cause timeout with newer python (acknowledged in test comment)
> +    "test_nonreturn_marker_local"
> +    # the mechanisms that hook into the python import machinery seem broken on newer python
> +    "TestBridgeHookImport"
> +  ];
> +
> +  pythonImportsCheck = [ "jfx_bridge" ];
> +

add `passthru.updateScript = nix-update-script { };`

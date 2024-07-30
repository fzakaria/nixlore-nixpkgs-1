From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 22:00:11 +0000
Message-ID: <325541.rc1697651208@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695249386@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695249386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697651208
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phply/default.nix b/pkgs/development/python-modules/phply/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-Cyd3TShfUHo0RYBaBfj7KZj1bXCScPeLiSCLZbDYSRc=";
> +  };
> +
> +  dependencies = [ ply ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "phply" ];

So in an earlier review I went through all code and removed stuff like `fetchFromGitHub { repo = pname; .. }`. The rationale behind it actually makes sense to me, even though it's a super widely used pattern: Changing the `pname` is unlikely to be correlated with a change in the repo location. I'd assume the same about the python module name.

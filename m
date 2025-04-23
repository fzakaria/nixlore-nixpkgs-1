From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymonocypher: init at 4.0.2.5
Date: Wed, 23 Apr 2025 10:39:35 +0000
Message-ID: <401063.rc2055767800@nixpkgs.nixlore.dev>
In-Reply-To: <401063.patch.443f59e780fc@nixpkgs.nixlore.dev>
References: <401063@nixpkgs.nixlore.dev> <401063.patch.443f59e780fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401063#discussion_r2055767800
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymonocypher/default.nix b/pkgs/development/python-modules/pymonocypher/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-3vnF2MnrjI7pRiOTjPZ0D8tDojfdGJ2kSlLqF7Kkp5Y=";
> +  };
> +
> +  buildInputs = [ monocypher ];
> +
> +  doCheck = true;
> +
> +  pythonImportsCheck = [ "monocypher" ];

You need to add `unittestCheckHook` for tests on `checkPhase`:
```suggestion
  doCheck = true;

  pythonImportsCheck = [ "monocypher" ];
  
  nativeCheckInputs = [
    unittestCheckHook
  ];
```

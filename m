From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymonocypher: init at 4.0.2.5
Date: Wed, 23 Apr 2025 11:36:48 +0000
Message-ID: <401063.rc2055857287@nixpkgs.nixlore.dev>
In-Reply-To: <401063.rc2055767800@nixpkgs.nixlore.dev>
References: <401063@nixpkgs.nixlore.dev> <401063.rc2055767800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401063#discussion_r2055857287
X-GitHub-Login: mightyiam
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

Thank you, @renesat! Good now? Build log shows

```
python3.12-pymonocypher> Executing unittestCheckPhase
python3.12-pymonocypher> unittest flags: ''
python3.12-pymonocypher> ..../nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/unittest/case.py:589: DeprecationWarning: Provide the full 64-byte key from generate_signing_key_pair()
python3.12-pymonocypher>   if method() is not None:
python3.12-pymonocypher> ..........
python3.12-pymonocypher> ----------------------------------------------------------------------
python3.12-pymonocypher> Ran 14 tests in 0.096s
python3.12-pymonocypher>
python3.12-pymonocypher> OK
python3.12-pymonocypher> Finished executing unittestCheckPhase
```

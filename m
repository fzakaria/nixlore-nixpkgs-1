From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flask-session: cleanup & fix on darwin
Date: Wed, 26 Feb 2025 20:46:27 +0000
Message-ID: <385237.rc1972385194@nixpkgs.nixlore.dev>
In-Reply-To: <385237.patch.da297a598802@nixpkgs.nixlore.dev>
References: <385237@nixpkgs.nixlore.dev> <385237.patch.da297a598802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385237#discussion_r1972385194
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
> @@ -53,26 +54,36 @@ buildPythonPackage rec {
> [...]
> -  disabledTests = [ "test_mongo_default" ]; # unfree
> +  disabledTests =
> +    [
> +      # unfree
> +      "test_mongo_default"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # ConnectionRefusedError: [Errno 61] Connection refused

Why's this still happening now that `__darwinAllowLocalNetworking` is set?

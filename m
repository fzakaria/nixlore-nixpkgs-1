From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: Implement full upstream test suite in nixosTests.stargazer
Date: Mon, 25 Dec 2023 21:55:27 +0000
Message-ID: <272779.rc1436157712@nixpkgs.nixlore.dev>
In-Reply-To: <272779.patch.40eccbfa8702@nixpkgs.nixlore.dev>
References: <272779@nixpkgs.nixlore.dev> <272779.patch.40eccbfa8702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272779#discussion_r1436157712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/stargazer.nix b/nixos/tests/web-servers/stargazer.nix
> @@ -1,4 +1,47 @@
> [...]
> +  };
> +  scgi_server = pkgs.stdenv.mkDerivation rec {
> +    pname = "stargazer-test-scgi-server";
> +    version = pkgs.stargazer.version;
> +    src = test_src;
> +    buildInputs = with pkgs; [ python3 ];
> +    configurePhase = "true";
> +    buildPhase = "true";

```suggestion
    dontConfigure = true;
    dontBuild = true;
```

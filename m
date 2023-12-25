From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: Implement full upstream test suite in nixosTests.stargazer
Date: Mon, 25 Dec 2023 21:55:55 +0000
Message-ID: <272779.rc1436157754@nixpkgs.nixlore.dev>
In-Reply-To: <272779.patch.40eccbfa8702@nixpkgs.nixlore.dev>
References: <272779@nixpkgs.nixlore.dev> <272779.patch.40eccbfa8702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272779#discussion_r1436157754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/stargazer.nix b/nixos/tests/web-servers/stargazer.nix
> @@ -7,25 +50,85 @@
> [...]
>      geminiserver.wait_for_unit("stargazer")
>      geminiserver.wait_for_open_port(1965)
>  
> -    with subtest("check is serving over gemini"):
> -      response = geminiserver.succeed("${pkgs.gemget}/bin/gemget --header -o - gemini://localhost:1965")
> +    with subtest("stargazer test suite"):
> +      response = geminiserver.succeed("sh -c 'cd ${test_env}; ${test_script}/bin/test'")
> +      # response = geminiserver.succeed("sh -c 'cd ${test_env}; sleep 1; ${test_script}/bin/test --checks TLSClaims'")

```suggestion
```

if we want to keep it, we should remove sleep 1 because that's racy

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auth0-cli: 1.1.2 -> 1.4.0
Date: Tue, 09 Apr 2024 22:27:19 +0000
Message-ID: <301875.c2046143668@nixpkgs.nixlore.dev>
In-Reply-To: <301875@nixpkgs.nixlore.dev>
References: <301875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301875#issuecomment-2046143668
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nix-review` output only shows the last part of the issue. It starts:

```bash
[...]
Running phase: checkPhase
ok      github.com/auth0/auth0-cli/internal/analytics   0.005s
ok      github.com/auth0/auth0-cli/internal/ansi        0.005s
ok      github.com/auth0/auth0-cli/internal/auth        20.044s
ok      github.com/auth0/auth0-cli/internal/auth/authutil       3.057s
ok      github.com/auth0/auth0-cli/internal/buildinfo   0.003s
Error: failed to deploy action with ID "1221c74c-cfd6-40db-af13-7bc9bb1c38db": 400 Bad Request
Usage:
  deploy [flags]

Examples:
  auth0 actions deploy
[...]
Flags:
  -h, --help              help for show
  -l, --language string   Language of the custom text. (default "en")

--- FAIL: TestFetchUniversalLoginBrandingData (0.01s)
    --- FAIL: TestFetchUniversalLoginBrandingData/it_can_correctly_fetch_universal_login_branding_data (0.00s)
        universal_login_customize_test.go:958: 
[...]
```

At first glance I would says that the test want to perform a "real" web requests. As the tests are passing locally according to your analysis, I guess that this test is not mocked.

The quick solution would be to skip the failing test. The sandbox has no network access.

```nix
  preCheck = ''
    [...]
    # Tests requires network access
    substituteInPlace internal/cli/universal_login_customize_test.go \
      --replace-fail "TestFetchUniversalLoginBrandingData" "SkipFetchUniversalLoginBrandingData"
  '';
```

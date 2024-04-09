From: "sjbodzo" <sjbodzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auth0-cli: 1.1.2 -> 1.4.0
Date: Tue, 09 Apr 2024 15:25:06 +0000
Message-ID: <301875.c2045476434@nixpkgs.nixlore.dev>
In-Reply-To: <301875@nixpkgs.nixlore.dev>
References: <301875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301875#issuecomment-2045476434
X-GitHub-Login: sjbodzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 301875` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> Build fails due to failure in the test suite.
> 
> ```shell
> error: builder for '/nix/store/4nfarslfq9irxjzl4ahsxw1sxdsw4k16-auth0-cli-1.4.0.drv' failed with exit code 1;
>        last 10 log lines:
>        >                                -     (string) (len=19) "usernamePlaceholder": (string) (len=25) "Username or email address",
>        >                                  -     (string) (len=17) "wrong-credentials": (string) (len=26) "Wrong username or password",
>        >                                   -     (string) (len=23) "wrong-email-credentials": (string) (len=23) "Wrong email or password"
>        >                                 +    (string) (len=5) "login": (map[string]interface {}) (len=1) {
>        >                                     +     (string) (len=5) "title": (string) (len=33) "Welcome friend, glad to have you!"
>        >                                       }
>        >                 Test:           TestFetchUniversalLoginBrandingData/it_uses_a_default_branding_theme_if_it_fails_to_fetch_it
>        > FAIL
>        > FAIL        github.com/auth0/auth0-cli/internal/cli 8.333s
> ```

As someone new to Nix, what would you suggest (if anything) that I do for this to be upstreamed? @fabaff or @MatthewCroughan , thanks in advance for help.

I have: 
- reviewed the Go module builder [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix) to see if anything stood out to explain discrepancy locally on my box versus via Nix invocation 
- downloaded the referenced repo onto my host (outside of my flake environment) and ran the full unit test suite [and the single test that reports failure]: ```go test -v -race $(go list ./... | grep -vE "vendor|tools|mock") -coverprofile="coverage-unit-tests.out"```
   - my host is Darwin ARM64 (M2 Max) running MacOS on Sonoma 14.4.1 with Go version 1.22.2
   - the test passes (both in the full suite run and in isolation)

I intend to rebuild my primary Linux machine in the next 2-3 weeks (time permitting), and should have a reliable Nix environment running on ARM64. Anything else I can do to troubleshoot / help here?

From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oatmeal: init at 0.12.3
Date: Thu, 04 Jan 2024 01:22:47 +0000
Message-ID: <277622.c1876183582@nixpkgs.nixlore.dev>
In-Reply-To: <277622@nixpkgs.nixlore.dev>
References: <277622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277622#issuecomment-1876183582
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustPlatform.buildRustPackage` runs `cargo test` by default. The following tests are failing:

```console
[user@hostname:~/oatmeal]$ nix-build -A oatmeal
failures:
    domain::services::app_state::tests::init::it_inits_and_reloads_from_session
    infrastructure::backends::langchain::tests::it_fails_health_checks
    infrastructure::backends::langchain::tests::it_gets_completions
    infrastructure::backends::langchain::tests::it_lists_models
    infrastructure::backends::langchain::tests::it_successfully_health_checks
    infrastructure::backends::ollama::tests::it_fails_health_checks
    infrastructure::backends::ollama::tests::it_gets_completions
    infrastructure::backends::ollama::tests::it_lists_models
    infrastructure::backends::ollama::tests::it_successfully_health_checks
    infrastructure::backends::openai::tests::it_fails_health_checks
    infrastructure::backends::openai::tests::it_gets_completions
    infrastructure::backends::openai::tests::it_lists_models
    infrastructure::backends::openai::tests::it_successfully_health_checks

test result: FAILED. 76 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s
```

@dustinblackman, do these tests rely on behaviors not allowed on the sandbox, for example, network access?

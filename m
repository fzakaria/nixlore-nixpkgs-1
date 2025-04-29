From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Tue, 29 Apr 2025 17:25:30 +0000
Message-ID: <378105.c2839662189@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2839662189
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, building on Darwin success, and to build the package, is running the rust tests, is that correct?

Yes, by default tests are required to pass.

You can add the below to the derivation to skip the failing tests

```nix
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    # fail in Darwin sandbox
    "--skip=cli::cli::tests::nested_network_dependency_run_test"
    "--skip=cli::cli::tests::relaxed_shadowing_run_test"
    "--skip=cli::cli::tests::relaxed_struct_shadowing_run_test"
    "--skip=cli::cli::tests::nested_local_dependency_run_test"
  ];
```

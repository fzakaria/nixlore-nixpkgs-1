From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Wed, 30 Oct 2024 23:17:25 +0000
Message-ID: <340136.c2448648944@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2448648944
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are great questions @nobodyinperson :smile: let me see what I can do to answer them..

> * what file/expression do I use as start? (probably the existing acme tests)

Yes, the [existing acme tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/acme.nix) can be extended to cover this use case.

Some basics on NixOS tests: The main docs are in the [NixOS manual](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests). It is missing a couple of things though, notably a high level overview and instructions on different execution modes.

- In a NixOS test, you define 1 or more NixOS VMs (nodes) and a `testScript` Python program to execute. When built, the script will be executed and, if successful, will result in a store path.
- Technical detail: NixOS tests are derivations base on the [runTest](https://github.com/NixOS/nixpkgs/blob/7b6331c96c3d00d034f54395f939a968c99da574/nixos/lib/testing/default.nix#L8) module. A [Python program](https://github.com/NixOS/nixpkgs/tree/master/nixos/lib/test-driver) guides the test execution, managing VMs and performing the specified assertions on them. Using `specialisation`s provides a way to create multiple node configurations without creating multiple full-fledged VMs.
- To build (AKA run) a NixOS test in a flake-like manner, you can use something like `nix build --print-build-logs .#nixosTests.acme` (assuming working directory == nixpkgs).
- If you need to step through the test suite or interrogate the nodes, you can run the test interactively by first building the interactive driver with `nix build .#nixosTests.acme.driverInteractive` and then running `result/bin/nixos-test-driver`.

This leads nicely into question 2 + 3...

> * how exactly would I run that test?
> * how do I simulate the test being open to the internet and the whole letsencrypt thing? 🤔

The ACME test script creates a few nodes to get the job done:

- `acme`: This is our mock LetsEncrypt server, powered by [pebble](https://search.nixos.org/packages?channel=unstable&show=pebble&from=0&size=50&sort=relevance&type=packages&query=pebble).
- `dnsserver`: A mock DNS server used to test DNS-01 resolution, utilising [pebble-challtestsrv](https://github.com/letsencrypt/pebble/blob/main/cmd/pebble-challtestsrv/README.md).
- `webserver`: Houses integration tests for most of the modules features + use cases, most notably integration with HTTP servers - nginx, httpd and Caddy. Note the extensive use of specialisations.
- `client`: A simple node used to test the validity of configured certs on the webserver services.

This results in a fully simulated ACME world, where we have a trusted certificate authority that can generate signed certs using any challenge mechanism.

The `testScript` is also fairly extensive, as it has to step through each specialisation and perform assertions on the state of the certificates in each configuration. There is lots of error handling helper code to deal with the fact that it's nigh impossible to synchronise configuration switches + readiness across multiple NixOS VMs.

With all this in mind, adding a test for TLS ALPN should be relatively straight forward. You need to add a specialisation to the webserver which configures the challenge as appropriate, then add an assertion in the testScript to ensure it works.

Other maintainers/readers: Would there be value in putting the contents of this comment on the wiki somewhere? It is a hodgepodge of testing info, but perhaps others may find it useful.

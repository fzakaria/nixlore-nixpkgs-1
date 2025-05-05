From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: disable flaky test
Date: Mon, 05 May 2025 18:09:14 +0000
Message-ID: <404247.c2851903537@nixpkgs.nixlore.dev>
In-Reply-To: <404247@nixpkgs.nixlore.dev>
References: <404247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404247#issuecomment-2851903537
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it just happened again during a nixpkgs-review under high load:
```sh
       > FAILED tests/test_core.py::test_github_oidc_flow_works_with_azure - requests.exceptions.ChunkedEncodingError: ("Connection broken: ConnectionRe...
```
which probably means a timeout (or it doesn't like the sandbox).

Let's keep an eye on the x86-64-darwin Hydra build as that frequently surfaces timing-sensitive tests.

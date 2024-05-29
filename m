From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.1 -> 1.3.2
Date: Wed, 29 May 2024 00:36:06 +0000
Message-ID: <315423.c2136316531@nixpkgs.nixlore.dev>
In-Reply-To: <315423@nixpkgs.nixlore.dev>
References: <315423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315423#issuecomment-2136316531
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it nontrivial to bump the dependency in Apptainer 1.2.5?

It'll most likely be trivial, as most updates I could recall were simple version bumps. The actual case depends on the test result after bumping.

Everything will be alright if `apptainer` and `apptainer.tests` builds, and `nix run .#apptainer exec "$(nix build --no-link --print-out-paths .#apptainer.tests.image-hello-cowsay)" hello` runs.

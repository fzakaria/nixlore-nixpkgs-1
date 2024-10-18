From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Fri, 18 Oct 2024 15:09:32 +0000
Message-ID: <349521.c2422696449@nixpkgs.nixlore.dev>
In-Reply-To: <349521@nixpkgs.nixlore.dev>
References: <349521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521#issuecomment-2422696449
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I see that the build fails using the sandbox because during the buildPhase we switch from `yarn` to `bazel` and yarn tries to download bazel which fails because we don't have any internet access in the build phase. A a result, this package becomes a lot more difficult because it uses both yarn (for compiling the typescript) and bazel for creating the vsix. I don't have any experience with bazel, so any inputs are highly appreciated.

Maybe a double mkDerivation, e.g first derivation for the yarn deps to execute tsc -b and then a second mkDerivation for Bazel?

Pinging @lelgenio and @dotlambda for help.

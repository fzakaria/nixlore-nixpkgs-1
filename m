From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.applyToOverridable: init
Date: Sun, 19 Nov 2023 21:07:30 +0000
Message-ID: <266232.c1817977703@nixpkgs.nixlore.dev>
In-Reply-To: <266232@nixpkgs.nixlore.dev>
References: <266232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266232#issuecomment-1817977703
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspecting deeper into the `lib.extendDerivation`, it came to me that simply adding a function like `lib.applyToOverridable` doesn't solve all the problem, as `extendDerivation` also changes the attributes of each derivation output. The issue needs to be fixed directly inside `extendDerivation`. Such fix would also address the TODO comments inside the implementation.

`lib.applyToOverridable` still has its use cases, but let's leave it to someone who really need it.

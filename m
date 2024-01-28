From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sun, 28 Jan 2024 20:25:04 +0000
Message-ID: <282148.c1913711998@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-1913711998
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured it out.
The problem was that bazel deps have some files referencing buildInputs, so when there's an update to any of the inputs (in this case: ibus, qt6.qtbase) it will try to access the old inputs and break on build. I assume this was the reason why aarch64 builds were failing too, because of different inputs for different architectures.
Fortunatly, those references could be generated on build so they could be deleted on fetchAttrs.preInstall.
I will update the PR with the patch once I can confirm it builds.

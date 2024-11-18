From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: Add timeout-multiplier
Date: Mon, 18 Nov 2024 10:32:38 +0000
Message-ID: <356589.c2482628971@nixpkgs.nixlore.dev>
In-Reply-To: <356589@nixpkgs.nixlore.dev>
References: <356589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356589#issuecomment-2482628971
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please. It’s more likely to fix things than break them, since we have to work around test timeouts frequently. The worst case is that a test that will actually timeout runs into the global build timeout, but that seems fine? I guess the question is whether tests that spin forever are going to add a noticeable amount of CPU load to Hydra, but those packages should just be marked as broken or the test skipped.

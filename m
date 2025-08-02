From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Sat, 02 Aug 2025 22:23:34 +0000
Message-ID: <421427.r3081354455@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427#pullrequestreview-3081354455
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Removing the `machine.sleep` from the Qtile vm does make it flaky since the driver may send the key combo before qtile has fully initialized.
However, I agree that this is not a great reproducible solution. After a bit of talking in the discord, we are agreeing that patching the config to use qtile startup hook might be the cleanest

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Fri, 15 Nov 2024 01:03:35 +0000
Message-ID: <356043.r2437474908@nixpkgs.nixlore.dev>
In-Reply-To: <356043@nixpkgs.nixlore.dev>
References: <356043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356043#pullrequestreview-2437474908
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the miscommunication on the earlier PR, and thanks for sending this. Since it’s identical to the previous package with a different JDK version, I’m happy to trust your testing.

However, there is a mismatch between the `pkgs/by-name` path and the attribute. This will result in a `bisq` attribute that uses the default `openjdk`, which is presumably not what you want. I recommend either renaming the directory to `bisq2`, or removing the line from `all-packages.nix` entirely and using `(jdk23.override …)` directly in the package definition. I apologize that the reviewer didn’t catch this on the previous PR.

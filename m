From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: module and test fixes for v0.6.0
Date: Tue, 14 May 2024 23:09:15 +0000
Message-ID: <311766.c2111307268@nixpkgs.nixlore.dev>
In-Reply-To: <311766@nixpkgs.nixlore.dev>
References: <311766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311766#issuecomment-2111307268
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stalwart package should contain the nixos-test, so that the test is run in CI.
```diff
-passthru.update-script = nix-update-script { };
+passthru = {
+  update-script = nix-update-script { };
+  stalwart-mail = nixosTests.stalwart-mail;
+};
```
(Don't forget to add `nixosTests` as an input at the top)

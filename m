From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: add lima-additional-guestagents to dependencies
Date: Thu, 10 Jul 2025 01:51:14 +0000
Message-ID: <423273.c3054969999@nixpkgs.nixlore.dev>
In-Reply-To: <423273@nixpkgs.nixlore.dev>
References: <423273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423273#issuecomment-3054969999
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mvillafuertem @cduong-a

Here's the tracker for this PR, which is relevant to your channel: https://nixpkgs-tracker.ocfox.me/?pr=423273

This might also provide a workaround for your shell.nix (or flake.nix) or for installing packages, until the channel updates..

```diff
-                  colima
+                  (colima.override {
+                    lima = lima.override {
+                      withAdditionalGuestAgents = true;
+                    };
+                  })
```

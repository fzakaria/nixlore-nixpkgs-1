From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [enhancement] Detach setup hooks from `setupHook`
Date: Fri, 02 Aug 2024 21:24:34 +0000
Message-ID: <331858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331858
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A long time ago I tried to create a setup hook for Zig. 
Then I notice something annoying: 

When using `setupHook = ./setup-hook;` it causes a rebuild of the whole derivation when modified, even if nothing changed outside the script.

To avoid this annoyance, I created another derivation for the setup hook only.

My suggestion is that we should do this more often.

There is a precedent for this approach in waf and wafHook.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331858

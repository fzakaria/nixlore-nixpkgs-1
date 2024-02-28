From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nodejs: remove references to build dependencies"
Date: Wed, 28 Feb 2024 14:45:37 +0000
Message-ID: <292101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#253156

nodejs really, really wants those references. When using remove-reference-to, it complains on startup that the hash of the json that lists track is invalid and when changing it in postConfigure in config.gypi, gyp will complain about invalid python code. I give up.

@tie

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292101
base-commit: 074a096a379e815dcb7b6d3c6e201336944ab318

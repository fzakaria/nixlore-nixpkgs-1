From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner exposes dotnet v6 into build environments, thus breaking them
Date: Wed, 23 Oct 2024 23:04:31 +0000
Message-ID: <350806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350806
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PATH` in the build jobs always starts with `/nix/store/cdj6q50nq8zaqczpkbpya43pa0qd96nw-dotnet-runtime-6.0.33/bin`, if I add a custom dotnet SDK into `extraPackages` it has lower precedence and is never used.

So, the runner cannot be used to build dotnet projects without quirks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350806

From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Sat, 31 May 2025 10:50:37 +0000
Message-ID: <402019.c2924931554@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2924931554
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea how to handle the check if the package is split?
```
- Because pkgs/by-name/de/depthai-core exists, the attribute `pkgs.depthai-core` must be defined like

    depthai-core = callPackage ./../by-name/de/depthai-core/package.nix { /* ... */ };

  However, in this PR, it isn't defined that way. See the definition in pkgs/top-level/all-packages.nix:363

    depthai-core
```

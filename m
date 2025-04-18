From: "jokesper" <jokesper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement Conditional imports
Date: Fri, 18 Apr 2025 15:52:58 +0000
Message-ID: <399527.c2815687665@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527#issuecomment-2815687665
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could take a `disabledModules = [mkIf a b]` make `b` into a conditional module with the condition `!a`.

This would need to be propagated and would lead to modules in a `disabledModules` inside of a disabled module to be reenabled.
Currently this is not the case. Is this a bug?
We could also stack on further special cases by only propagating to the module contents not the `disabledModules` to keep this case.
Fixing the (presumably) bug would be a better solution (maybe).

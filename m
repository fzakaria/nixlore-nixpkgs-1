From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Thu, 10 Oct 2024 14:18:45 +0000
Message-ID: <318673.c2405226522@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#issuecomment-2405226522
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because microsoft/vscode 1.94.0 has migrated to npm again, currently it is impossible to package vscode from source. Reasons are:

- It uses npm, and the offline cache produced by npm itself cannot be reproduced.
- `prefetch-npm-deps` cannot deal with such complex project, (i.e. vscode), there are many "package-lock.json" needs to be prefetched, but optional dependencies must be ignored, `prefetch-npm-deps` seems to be confused by that. Also, npm's "git" deps are causing trouble (e.g. https://registry.npmjs.org/@emmetio%2Fstream-reader).

I'd like to find out a workaround and file another PR, since the build system has changed significantly.

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Thu, 19 Dec 2024 17:13:26 +0000
Message-ID: <347194.c2555189201@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2555189201
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I scanned through all the packages built with `buildPython*` that the CI would evaluate by raising warnings when the no-longer-Bash-expanded attributes contain quotations (`""`, `''`), dollar signs (`$`), or globs (`*`, `disabledTests` and `disabledTestPaths` are excluded from the globbing check). After fixing `python3Packages.mysql-connector` and  `python3Packages.vowpalwabbit`, I found no remaining Python packages that would break when we stop Bash-expanding the flags. (Thank you @wolfgangwalther for #352976!)

Considering that it's legal for command-line arguments to contain those symbols after this change, I don't know if having those warnings turned on by default is proper or how it could be integrated into Nixpkgs, so I don't include them in this PR.

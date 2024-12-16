From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Mon, 16 Dec 2024 22:26:23 +0000
Message-ID: <347194.c2546982898@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2546982898
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now, I realized that `disabledTestPaths` in `pytestCheckHook` is Bash-expanded twice as a string in the current `master` implementation.
1. As a string: Bash-expand and convert to an array -> join other flags as a command string -> Bash-expand and execute.
2. As a Bash array: not supported in the current implementation before this change.

Does it even make sense to provide backward compatibility to the double-expansion behavior? (I expand it only once as a string and none as a Bash array on this feature branch.)

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Thu, 28 Mar 2024 17:07:29 +0000
Message-ID: <299622.c2025710991@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2025710991
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-implement the `__structuredAttrs` fix with `cmakeFlagsArray`. The original precedence, i.e. `setup-hook-provided flags > cmakeFlags > cmakeFlagsArray`, is kept by first prepend `cmakeFlagsArray` with `cmakeFlags` (`__structuredAttrs` handling goes here), and then prepend `cmakeFlagsArray` with setup-hook-provided. The resulting flags are all included in `cmakeFlagsArray`, which will then be used in the command executing `cmake`.

The changes made to the build environment, comparing to the current setup hook implementation, is that the flags provided by the setup hook is injected into `cmakeFlagsArray` instead of `cmakeFlags`, and `cmakeFlags` itself is also injected into `cmakeFlagsArray`. This should not cause trouble unless `cmakeFlags` is searched against after `cmakeConfigPhase`, an extreme case that thankfully doesn't appear in the Nixpkgs codebase. (To validate that, I searched across the code with regular expression `cmakeFlags(?! =)` in VSCode and went through each of the 341 matches across 112 files.)

I personally think that the precedence should be reversed, but I won't change it here to limit the scope of this PR.

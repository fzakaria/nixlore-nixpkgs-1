From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.streaming-form-data: 1.13.0 -> 1.19.1
Date: Tue, 10 Jun 2025 19:02:51 +0000
Message-ID: <415656.c2960312919@nixpkgs.nixlore.dev>
In-Reply-To: <415656@nixpkgs.nixlore.dev>
References: <415656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415656#issuecomment-2960312919
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the package doesn't build on Python 3.10 due to the build of the current version of sphinx, a transitive dependency of requests-toolbelt (which is only required for testing), being disabled for Python 3.10.

What's the usual way to handle this? Disable the build for Python 3.10? Disable the tests for Python 3.10? Or just let the evaluation of `python310Packages.streaming-form-data` fail when sphinx is tried to be evaluated?

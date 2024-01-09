From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Tue, 09 Jan 2024 04:42:27 +0000
Message-ID: <272838.c1882403711@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1882403711
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another darwin issue on ofborg:
```
Error in fail: libtool_check_unique failed to generate. Please file an issue at https://github.com/bazelbuild/apple_support/issues with the following:
return code 1, stderr: xcode-select: error: No developer tools were found and no install could be requested (possibly because there is no active GUI session).
If developer tools are located at a non-default location on disk, use `sudo xcode-select --switch path/to/Xcode.app` to specify the Xcode
```
Locally, installing xcbuild is enough in an impure environment, but I'm not sure how would we work around this elsewhere. This seems to be a longstanding issue: https://github.com/NixOS/nixpkgs/issues/30590 ([the comment](https://github.com/NixOS/nixpkgs/issues/30590#issuecomment-355023103) didn't resolve it in CI)

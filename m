From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Wed, 03 Jul 2024 10:44:05 +0000
Message-ID: <322641.c2205767528@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2205767528
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated some more and the problem is not specific to `xcodebuild` or macOS at all. [It also happens on Linux with other tools.](https://stackoverflow.com/questions/19120263/)

tl;dr: When piping output to a tool that may exit prematurely, without consuming all its input, the process on the left of the pipe receives a `SIGPIPE` and the standard reaction leads to exit code 141.

So piping to `head -n1` within a script with pipefail enabled is brittle and may break as it does here. This should work reliably:

```
versionInfo=$($out/bin/xcodebuild -version)
currVer="${versionInfo%%$'\n'*}"  # Xcode version is in the first line
```

Do you think this is better than masking the exit code with `|| true`? It should be more robust, as it checks the exit code, but conveys the intention a little less clearly.

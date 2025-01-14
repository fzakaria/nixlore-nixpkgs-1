From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espflash: 3.2.0 -> 3.3.0
Date: Tue, 14 Jan 2025 11:36:07 +0000
Message-ID: <373704.c2589684023@nixpkgs.nixlore.dev>
In-Reply-To: <373704@nixpkgs.nixlore.dev>
References: <373704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373704#issuecomment-2589684023
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at this yesterday but I didn't get around to making a PR yet. To get around the test issue I instead used
```
  postPatch = ''
    substituteInPlace espflash/src/cli/monitor/external_processors.rs \
      --replace-fail no-run no_run
  '';
```
but I don't know enough about Rust to understand why this error didn't show up for upstream or if this is the correct solution (I just followed the error text).

Also, `libudev` can be switched off now with a feature flag, but I don't know if this is something we want to support in nixpkgs.

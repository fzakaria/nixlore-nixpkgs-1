From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Fri, 29 Nov 2024 08:33:32 +0000
Message-ID: <333546.c2507320245@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2507320245
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this in the log.
```
    "-I",
    "macosx\/usr\/lib\/swift",
```
xcbuild uses a symbolic SDK name because it can’t handle an absolute path to an SDK, which results in an incorrect `SDKROOT` for the wrapper.

The Swift wrapper needs updating to use `$DEVELOPER_DIR/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk` instead of `SDKROOT`. Unless someone beats me to it, I’ll open a PR in the morning (EST) to fix it.

That just leaves the `error: underlying Objective-C module 'Kit' not found` error.

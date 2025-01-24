From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Fri, 24 Jan 2025 12:59:22 +0000
Message-ID: <323869.c2612476366@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2612476366
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun.

As discussed in https://github.com/NixOS/nixpkgs/pull/370180, ROCm’s use of a wrapped compiler seems a bit weird/dodgy in general. But in this case I guess it’s passing the correct target anyway? We could refine this check so that it accepts `--target` as long as it matches the expected one.

`cc-wrapper` changes will need to go through `staging` and therefore take a couple of weeks, yes. In the meantime perhaps you can get the tests to stop passing `--target` or redirect their standard error or something. Maybe with a really hacky wrapper over the wrapper.

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Sun, 25 Aug 2024 13:22:22 +0000
Message-ID: <336550.c2308836645@nixpkgs.nixlore.dev>
In-Reply-To: <336550@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#issuecomment-2308836645
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, funny story, I need this on darwin ^^'. My goal is to symbolize linux pprof stacktraces automatically from my macos machine.

Ah. I wondered if there were use-cases like that.
 
> Maybe we could remove the dep only for the version of llvm used by the bootstrap?

The bootstrap overlays `llvmPackages` in the final stage, so the lack of this feature would be propagated.

One possibility is adding an `enableDebuginfod` feature flag that defaults to `!stdenv.isDarwin`, then you can enable it for your use case with an override. That won’t affect the LLVM in the stdenv, so it can use curl as necessary.

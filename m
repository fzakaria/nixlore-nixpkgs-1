From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove `withoutJit` passthru
Date: Thu, 31 Oct 2024 18:44:45 +0000
Message-ID: <352679.c2450591415@nixpkgs.nixlore.dev>
In-Reply-To: <352679@nixpkgs.nixlore.dev>
References: <352679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352679#issuecomment-2450591415
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok I see. Would it make sense to remove the `enableJIT` option from the module then as the jitiness can already be set via the package?

I don't think so, see the reasoning here in this commit: 43dbeae02d74eafc91ad269ebe9363ff5aed1842

> In this case we should throw an error rather than having one option overrule the other for no apparent reason.

With the reasoning in the commit mentioned above, you could imagine a future nixpkgs (or a fork?) setting a default postgresql with jit enabled. If you then want to disable JIT... you don't want an error here.

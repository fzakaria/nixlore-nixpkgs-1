From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Tue, 06 Aug 2024 11:25:55 +0000
Message-ID: <331782.c2271059736@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2271059736
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tricktron Thanks for the review.

> Unfortunately, the installCheck phase fails with a go runtime error:

You're linking to `aarch64-linux` build. I didn't check it on this platform, and I assume that it's a very different issue.

> Instead of applying the autopatchelf twice, can you try the following and move the installShellCompletion part to the fixupPhase like this:

I thought about putting it in the fixup phase, but I didn't like that all fixups will not be applied to generated completion scripts. It seems that scripts are not affected by fixups at this moment though, so I've moved it to the fixup phase as you suggested.

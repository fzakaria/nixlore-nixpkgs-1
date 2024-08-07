From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add darwin support
Date: Wed, 07 Aug 2024 09:12:30 +0000
Message-ID: <331824.c2273000161@nixpkgs.nixlore.dev>
In-Reply-To: <331824@nixpkgs.nixlore.dev>
References: <331824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331824#issuecomment-2273000161
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized there are three PRs (#191091, #248090, #268249) that have attempted to add Darwin support. However, I have noticed that they have all been marked as stale for more than half a year.

Unlike other PRs which separate the derivations between platforms, this PR aims to minimize changes, making it clearer and easier to review. Therefore, I still hope this can be merged.

I am also willing to assist in merging the other three PRs. Hope we can see Darwin support for logseq soon.

@kirillrdy @klchen0112, could I ask you to review and possibly help move this PR forward? 



---

Regarding some comments from @klchen0112 on https://github.com/NixOS/nixpkgs/pull/248090#issuecomment-1912065616

> 1. It's necessary to use makeWrapper in darwin? #268249

I think it's okay, more of a habit. However, if you prefer to remove it, I am willing to do so.


> 2. For linux, I think this is enough. #248090 add `curl expat openssl zlib` in buildinputs
>
> ```
> nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> buildInputs = [ stdenv.cc.cc];
> ```

I agree with you that `curl expat openssl zlib` is not needed in #191091.


> 3. `runHook preInstall` and `runHook postInstall` should be added for darwin build?

Haha, I just know it is optional. I think maybe it is helpful for overlays?

From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gex: fix Darwin build
Date: Mon, 26 May 2025 21:34:45 +0000
Message-ID: <410749.c2910659571@nixpkgs.nixlore.dev>
In-Reply-To: <410749@nixpkgs.nixlore.dev>
References: <410749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410749#issuecomment-2910659571
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I figured it would work without zlib on Linux, since that build isn't broken in hydra. But ideally we don't want a vendored version of code built "behind our back" so to speak. For example, it's a problem when zlib comes out with a CVE and we'd need to know that the Cargo.lock needs to be updated here manually. Much better to just patch zlib in nixpkgs, and the fix can flow seamlessly to all packages that use it

That said, gex being broken on Darwin isn't good, and I'd rather merge this and look into potential vendoring later

Hopefully someone with commit rights can get this merged soon :)

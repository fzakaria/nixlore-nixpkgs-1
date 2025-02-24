From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Mon, 24 Feb 2025 20:49:43 +0000
Message-ID: <275304.c2679614340@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2679614340
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that is essentially what haskell.nix does with a [sledge hammer](https://github.com/input-output-hk/haskell.nix/blob/c4e38ee5d48befdc89a2b0b78434f6d98e3458c6/compiler/ghc/default.nix#L824-L828).

Ha. That's precisely what I do as well...

> I'm currently investigating whether we can possibly avoid this since it requires re-implementing parts of the cross logic ourselves

I don't think we can avoid cross logic entirely on our side. In fact, we have a lot of conditionals already. I think the approach currently taken in #383165 is possibly even cleaner: We always pass `--target`, we always prefix the binaries (even in the native case), we tell Hadrian when it should consider it as cross and when it should not. Most consistent in a way.

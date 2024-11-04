From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Mon, 04 Nov 2024 09:04:28 +0000
Message-ID: <352298.c2454152102@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2454152102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex: 419 rebuilds?  What's the source?  I believe this rebuilds **all** of `haskellPackages` on `*-darwin` (in particular, `haskellPackages.ghc`).  That's many thousand rebuilds.

EDIT: I see ofBorg labels, so... I don't know.  Anyway, I expect this isn't too urgent and we move it to `staging`?  (will still reach 24.11)

EDIT2: for reference you can
```bash
nix eval -f. haskellPackages.ghc.outPath --argstr system aarch64-darwin
```
(and I came here by bisecting on the result of that)

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Mon, 20 May 2024 16:57:02 +0000
Message-ID: <296769.c2120836214@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2120836214
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe what you're asking for is a way to skip ahead to that point where we can change all package files to be single-fixpoint style?
I think we could come up with a layer function that basically just calls the existing `mkDerivation`, language-specific functions, etc, so that all package files can migrate mechanically without much of the benefits of actually having a single fixpoint.
When that's done, we remove those openings and something like S.O.S. could `fix` (EDIT: probably, `encapsulate`) those functions as it pleases.

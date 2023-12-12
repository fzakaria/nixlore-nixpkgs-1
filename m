From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zef: 0.21.0 -> 0.21.1
Date: Tue, 12 Dec 2023 09:08:49 +0000
Message-ID: <273322.c1851582788@nixpkgs.nixlore.dev>
In-Reply-To: <273322@nixpkgs.nixlore.dev>
References: <273322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273322#issuecomment-1851582788
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @stigtsp,

Don't worry about these changes, they are for the greater good of the package and just like you said, this is unlikely to break the package which has been tested manually before committing those changes.

Basically:

1. I switched the derivation to using the `finalAttrs` pattern and remove the `rec` keyword.
2. I replace `makeWrapper` with the equivalent `makeBinaryWrapper` which offers a better compatibility on Darwin platforms
3. I added the missing phases hooks
4. Switched from `sha256` to `hash` attribute
5. Removed the `with lib;`

If you prefer me to revert those changes (all at once), just let me know and I'll push the PR to revert them.

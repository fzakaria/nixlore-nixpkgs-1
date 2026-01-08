From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include Haskell packages documentation only if documentation.doc.enable is set
Date: Thu, 08 Jan 2026 20:06:56 +0000
Message-ID: <316768.c3725555663@nixpkgs.nixlore.dev>
In-Reply-To: <316768@nixpkgs.nixlore.dev>
References: <316768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316768#issuecomment-3725555663
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ight, i wanted to file a ticket about the GHC wrapper and just realized your issue is already about it.

A couple of words on NixOS: `buildEnv`, which builds the system path, only accepts extra outputs to link, it doesn't filter out an output not supplied in `extraOutputsToInstall`. By default, NixOS links "man", "doc" and "info", but it doesn't filter out the rest. You always can explicitly install a `PACKAGE.doc` even with `documentation.doc.enable = false` (which adds "doc" to `environment.extraOutputsToInstall`).

TLDR: your problem is that `ghc.withPackages` always installs documentation

Possible solution: don't install compilers/interpreters globally, keep them in devshells only

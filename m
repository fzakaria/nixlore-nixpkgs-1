From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Tue, 21 Jan 2025 17:15:02 +0000
Message-ID: <375423.c2605310343@nixpkgs.nixlore.dev>
In-Reply-To: <375423@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#issuecomment-2605310343
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > if we occasionally need extra packages anyway
> 
> This is the exact reason `overrideAttrs` exists.

For the record, `overrideAttrs` isn't helpful in this case.

`targetPkgs` isn't a derivation attr, it's an argument to [`buildFHSEnv`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/default.nix). Therefore it can't easily be overridden.

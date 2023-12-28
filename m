From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/buildNpmPackage: Hoist npmHooks into higher scope
Date: Thu, 28 Dec 2023 14:23:06 +0000
Message-ID: <277329.c1871221911@nixpkgs.nixlore.dev>
In-Reply-To: <277329@nixpkgs.nixlore.dev>
References: <277329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277329#issuecomment-1871221911
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you help explain some of the motivation for this change?

Sticking a derivation with a  `.override` in a `let` block like this means the overriden derivation (`npmHooks`) will be recomputed every time `buildNpmPackage` is called.
It is very inefficient.

From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Sun, 07 Sep 2025 13:27:16 +0000
Message-ID: <423615.c3263778105@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3263778105
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it broke tesseract is that tesseract is using `//` to set passthru. Basically `pkgs.tesseract // {passthru = {languages = ...;}}`.
This PR takes the result from the `//` and calls `overrideAttrs` on it which, if I understand it correctly looses these keys introduced by the attr merge.
I think this is just a bad code from in the tesseract package.I'll open a PR to fix it soon.

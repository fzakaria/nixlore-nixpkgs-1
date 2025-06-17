From: "CPlusPatch" <CPlusPatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Tue, 17 Jun 2025 19:14:58 +0000
Message-ID: <414837.c2981564099@nixpkgs.nixlore.dev>
In-Reply-To: <414837@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#issuecomment-2981564099
X-GitHub-Login: CPlusPatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I noticed an issue when using this PR to build one of my Bun apps.

With [this `bun.lock` file](https://pastebin.com/TnivCM36), the `stripJsonComments` function in `parser.js` incorrectly removes the `//` characters on line 358 of the lockfile (as well as about 20 other lines with the `//` characters in a hash), resulting in a broken output file.

When I removed the `stripJsonComments` function, the lockfile was processed as expected.

(also thanks for this PR, i've been stuck for months trying to properly package my Bun apps)

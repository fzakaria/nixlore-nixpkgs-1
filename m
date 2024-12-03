From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Tue, 03 Dec 2024 22:22:20 +0000
Message-ID: <360893.c2515671211@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2515671211
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that you apparently had no issues with the rocm build, while I had quite some trouble just to try make it compile. I do see that the clhpp package in nixpkgs was updated a few weeks ago, and in general, some time has passed, so that might have helped.
As for rocm, did you try to use the "generic" workflow of acpp, or did you instruct it to build for a specific gpu target? For me, only the latter worked when I tried it. The generic workflow always errored out at some point with rocm.

As for the open questions that you posed, I'd say updating to rocm6 is preferable, if it's possible as well as creating an alias in `pkgs/top-level/aliases.nix` that throws with a notice that the package has been renamed.

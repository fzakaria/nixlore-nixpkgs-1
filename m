From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: limit threads used for compression step
Date: Tue, 09 Jul 2024 15:28:50 +0000
Message-ID: <319870.c2218022070@nixpkgs.nixlore.dev>
In-Reply-To: <319870@nixpkgs.nixlore.dev>
References: <319870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319870#issuecomment-2218022070
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this check `enableParallelInstalling`, and if disabled, serially run `fd`? i don't really see it documented anywhere in what situations it should be checked.

Yeah, we probably should adhere to `enableParallelInstalling`. If you grep through nixpkgs, you can find hooks that depending on this variable set the number of jobs to `$NIX_BUILD_CORES`.

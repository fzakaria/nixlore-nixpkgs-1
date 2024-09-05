From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Thu, 05 Sep 2024 20:40:57 +0000
Message-ID: <339619.c2332593653@nixpkgs.nixlore.dev>
In-Reply-To: <339619@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#issuecomment-2332593653
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would've been maybe OK if opencv was more flexible about which versions opencv itself can be built against? But if we are forced to use an older cuda for opencv, and that forces us to use an older cuda for everything else, that's clearly wrong

To clarify, "this" above refers to patching out OpenCV's CMake requirement for CUDA version, correct? As in, it would be wrong to patch out the requirement because we should respect that it wants us to use a particular CUDA version for everything?

EDIT: I've got it in my TODOs to verify that we don't run into diamond-dependency issues where we have multiple versions of CUDA libraries in scope and packages load them arbitrarily because they're all in the same namespace. If you have any tips for testing that, I'd appreciate it -- I don't have any OpenCV code on hand I could think of to use to test that.

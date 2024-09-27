From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Fri, 27 Sep 2024 17:37:23 +0000
Message-ID: <344920.c2379762180@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2379762180
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary Darwin blocker is [Randy’s SDK rework](https://discourse.nixos.org/t/on-the-future-of-darwin-sdks-or-how-you-can-stop-worrying-and-put-the-sdk-in-build-inputs/50574), which is targeted for the next `staging` cycle and critical to the health of the platform. It will significantly reduce the burden of supporting macOS, both for the core Darwin maintainers and packagers of any software that works on it, and although it is mostly compatible, it still requires significant changes to the Darwin standard environment and some API deprecations. Missing 24.11 would be devastating for backports, especially as more and more packages are starting to require newer SDKs that we don’t currently have packaged, but thankfully the work is on track and has already been very well‐tested, so I expect it to be merged relatively uneventfully.

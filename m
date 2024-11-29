From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix webkit2gtk
Date: Fri, 29 Nov 2024 15:55:23 +0000
Message-ID: <358948.c2508072862@nixpkgs.nixlore.dev>
In-Reply-To: <358948@nixpkgs.nixlore.dev>
References: <358948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358948#issuecomment-2508072862
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is gonna require a lot of changes. We need to build wxGTK with webkitgtk_4_1 support. Upstream has a fork of wxWidgets with many changes to support this in their own builds: https://github.com/SoftFever/Orca-deps-wxWidgets

That would involve backporting https://github.com/wxWidgets/wxWidgets/pull/23633. I am not sure if we want to do this for everyone, or just Orca, but considering it has been merged upstream, it *might* be okay to backport it in general.

There is also https://github.com/wxWidgets/wxWidgets/commit/440b8639708f57e4b66f4e83a0e8eafd6417b0c8, but I am unsure if it is strictly needed. It might fix some issue in OrcaSlicer though.

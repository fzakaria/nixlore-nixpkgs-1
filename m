From: "jackatbancast" <jackatbancast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-utils on aarch64-apple-darwin
Date: Tue, 13 Feb 2024 16:30:58 +0000
Message-ID: <288468.c1941955836@nixpkgs.nixlore.dev>
In-Reply-To: <288468@nixpkgs.nixlore.dev>
References: <288468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288468#issuecomment-1941955836
X-GitHub-Login: jackatbancast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also bumped into this issue across both the `alacritty` and `teleport` packages today. I'm assuming there are a few other packages reliant on `xdg-utils` that build for darwin and will also hit this issue.

This [appears to be fixed](https://github.com/NixOS/nixpkgs/commit/28bd8790ade0c8efaa85b022e5ab28ed66cf66ec) in `master`, but does not appear to be included in the `23.11` channel yet.

For myself, I (temporarily) fixed this by adding an overlay to override `xdg-user-dirs` to the version available in `master`.

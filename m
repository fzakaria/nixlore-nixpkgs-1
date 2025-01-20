From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-remote-ssh: Use $VSCODE_AGENT_FOLDER instead of ~/.vscode-server to unbreak insiders
Date: Mon, 20 Jan 2025 22:21:05 +0000
Message-ID: <371839.c2603302271@nixpkgs.nixlore.dev>
In-Reply-To: <371839@nixpkgs.nixlore.dev>
References: <371839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371839#issuecomment-2603302271
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no clue if this is OK, I'll wait a bit for some feedback.

No great hurry from my side; while it'd be nice to get it merged, I manage this also well with a local patch, and I'd also love to get my first nixpkgs PR right. :D

Would it help if I explained more about the context (which must be familiar to the maintainer of the extension)? Although all this is deduced from reading the source and trying out things.

---

# Situation prior to my patch

The remote SSH extension runs the "vscode server", on the remote host. That server is implemented in JavaScript and is run using node.

I believe Microsoft has had enough problems with random node.js versions, so the extension downloads a node binary from the net, obviously requiring patching.

Vscode normally downloads the node binary to `~/.vscode-server/bin/node`. The patch in the derivation applies patchelf to that binary.

# My change

The only wart with this is that, well, the remote SSH in this package never worked for me. After some debugging I realized it's because I use vscode-insiders, the preview version of vscode. In that case the correct directory is `~/.vscode-server-insiders` instead of `~/.vscode-server`. Yet prior to my PR the patch hardcodes the path.

The path is passed to the patched JavaScript file. Unfortunately it doesn't seem to be documented what variables are passed to that script, which is minified and apparently closed source. But the original patch had found a good place to patch, the variables have English names, and `$VSCODE_AGENT_FOLDER` seems to be the correct variable. I feel much more confident after reading the test case which actually tests that vscode (non-insiders) can use this extension.

From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Thu, 19 Oct 2023 15:43:40 +0000
Message-ID: <261820.c1771252061@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1771252061
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I’ll try building node on `aarch64-darwin` with sandbox enabled. I think, ideally, Node.js build system should invoke Python directly on `gyp-mac-tool` since I assume it is also copied to the output, and we don’t want to reference native build inputs in the output. Although `patchShebang --build` followed by `patchShebang --update --host` for `mac_tool.py` should be fine too.

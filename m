From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Fri, 26 Jan 2024 21:49:23 +0000
Message-ID: <284085.c1912740769@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-1912740769
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is working except for `thorium_shell`. I can get it running by patching `$out/bin/..thorium-shell-wrapped-wrapped` (replacing `/oput` with `$out/opt`). But, it's failing with:
```
/nix/store/gw2zv8lcvv1pxzbxia8mkb142dq1d5m8-thorium-browser-120.0.6099.235/bin/..thorium-shell-wrapped-
wrapped: line 3: 169322 Trace/breakpoint trap   (core dumped) /nix/store/gw2zv8lcvv1pxzbxia8mkb142dq1d5
m8-thorium-browser-120.0.6099.235/opt/chromium.org/thorium/thorium_shell --enable-experimental-web-plat
form-features --debug --enable-clear-hevc-for-testing $@
[169325:169325:0100/000000.285630:ERROR:zygote_linux.cc(623)] Zygote could not fork: process_type gpu-p
rocess numfds 3 child_pid -1
[169325:169325:0100/000000.285756:ERROR:zygote_linux.cc(655)] write: Broken pipe (32)
```
So far the only issues I've seen similar to this are from appimages. If anyone has an idea, let me know.

**EDIT**: I solved it. See [ticktick](https://github.com/NixOS/nixpkgs/blob/1c4e260c70b9793ed655aeb08976b630781d1a14/pkgs/applications/office/ticktick/default.nix#L41-L44) for the inspiration. All binaries run.

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.buildLua: Strip `mpv-` from `pname` when inferring `scriptName`
Date: Tue, 12 Dec 2023 00:06:06 +0000
Message-ID: <270916.c1851092696@nixpkgs.nixlore.dev>
In-Reply-To: <270916@nixpkgs.nixlore.dev>
References: <270916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270916#issuecomment-1851092696
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. The motivation to be (seemingly) inconsistent with the `mpv[_-]` prefix was, for me, to follow whatever the upstream packaged called itself, but I'm not against dropping it in all cases.

To be clear, this change doesn't affect the drv's `pname`, only the value that will be used for `passthru.scriptName` if neither it nor `scriptPath` are set explicitly.

> The only issue I can see is if somebody makes an mpv script called e.g. `playlistmanager`, but I'm sure we can find another way to disambiguate in that case.

Not sure I get what you mean there?  Do you mean the name in nixpkgs (as in `mpvScripts.${foo}`) must be unique, or that `pname` should be?

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.buildLua: Strip `mpv-` from `pname` when inferring `scriptName`
Date: Tue, 12 Dec 2023 17:00:52 +0000
Message-ID: <270916.c1852442625@nixpkgs.nixlore.dev>
In-Reply-To: <270916@nixpkgs.nixlore.dev>
References: <270916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270916#issuecomment-1852442625
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S.: I'm realising that we could avoid looking at `scriptName` at all and just use the last component of `scriptPath`, since:
- when `scriptPath` is set, it's always correct to use its last component as `scriptName`:
  in principle, that can currently be set to rename a dir-packaged script, but I suspect that's more of a footgun than a feature; 
- `scriptPath` must (currently) be set anyway for dir-packaged scripts and scripts which aren't directly in the `sourceRoot`,
- it's not less ergonomic to set `scriptPath = "./foo.lua";` (rather than `passthru.scriptName`) in the remaining case where it wasn't inferred correctly.

That's pretty orthogonal to this PR — improving the heuristic is helpful regardless — but since it affects the same part of `buildLua.nix` it may make sense to do it at once (rather than have more conflicting PRs  :sweat_smile: )

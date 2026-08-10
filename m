From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Mon, 10 Aug 2026 10:00:05 +0000
Message-ID: <399463.c5238684887@nixpkgs.nixlore.dev>
In-Reply-To: <399463@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#issuecomment-5238684887
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably not the optimal way of doing this or if support for async plugins is even something that would be interesting to support in this initial PR but I thought I would bring it up at least!

The current plugins structure in this PR for `lib_dir`/`linkBinaries` in the
 package should already support this implicitly. You could "just" provide a plugin with your helper that is the `<interval>` directory for your plugins afaict, it should then be linked in `plugins/<interval>` for the agent.

Also accepting a mixed list of attrset/paths instead of only a list of paths might be a nice addition although maybe something that could/should be done later. Adding it should be rather easy but testing might be a bit more difficult.

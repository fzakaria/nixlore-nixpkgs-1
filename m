From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sat, 30 Aug 2025 10:24:09 +0000
Message-ID: <417048.c3239172993@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3239172993
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka the issue is not with fetchYarnBerryDeps, that works just fine (I see where the confusion may come from; I only meant to specify the offlineCache's size difference for a rough idea on what portion of the deps is unnecessary).

`yarn install` is the step where some deps are apparently built from source, like sqlite (required for the desktop app) but also e.g. wasm-pack (which is not). And that would, afaict, require adding additional buildInputs (or otherwise workarounds) in order to not fail. Unless I've missed something ^^'

Edit: I'm taking another look at `yarn workspaces focus`. I couldn't get that to work before but maybe I've missed something (or it could be different with yarn 4).

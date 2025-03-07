From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zed-editor: 0.176.2 -> 0.176.3
Date: Fri, 07 Mar 2025 10:19:41 +0000
Message-ID: <387808.c2706068375@nixpkgs.nixlore.dev>
In-Reply-To: <387808@nixpkgs.nixlore.dev>
References: <387808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387808#issuecomment-2706068375
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the second commit, I wanted to avoid recursively importing `zed-editor` altogether, but then we need to move the fhs letbinding to inside rustPackage.

Suggestion: add zed-editor as parameter to the fhs function and then use `passthru.fhs = fhs { zed-editor = finalAttrs.finalPackage; };`

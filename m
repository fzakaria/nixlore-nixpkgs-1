From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Fri, 27 Jun 2025 17:33:14 +0000
Message-ID: <419402.c3013885001@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3013885001
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran it through strace, and it does in fact try to put a lockfile at $HOME/.cache/jellyfin-tui.lock. I made a custom fork and turned that functionality off and lo and behold, building the package from that fork works without issue. Do you happen to know what the best practice for accommodating that lockfile in the package would be?

Good find. Then I think the solution is `nativeBuildInputs = [ writableTmpDirAsHomeHook ];`.

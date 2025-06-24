From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: run with app token & much higher rate limit
Date: Tue, 24 Jun 2025 06:52:46 +0000
Message-ID: <419188.c2999051594@nixpkgs.nixlore.dev>
In-Reply-To: <419188@nixpkgs.nixlore.dev>
References: <419188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419188#issuecomment-2999051594
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adjusted the comments and also added a `process.on('uncaughtException', () => clearInterval(reservoirUpdater))` line. This is something that I hit while working on a follow-up PR, when I introduced errors at first, the interval would never stop and the job run without ending. This should prevent that scenario.

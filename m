From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: log rate limits consistently
Date: Mon, 23 Jun 2025 07:03:11 +0000
Message-ID: <419080.c2995188881@nixpkgs.nixlore.dev>
In-Reply-To: <419080@nixpkgs.nixlore.dev>
References: <419080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419080#issuecomment-2995188881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/actions/runs/15817159894/job/44578045346:
- The backport action uses `NIXPKGS_CI_APP_ID`.
- It has a **limit of 12500**.
- So certainly different than the 5k "installation".
- Roughly 40 minutes into the hour, this only used *30* requests from those 12.5k.

So we can probably easily use the same app and a muuch bigger reservoir. This should make it easy to run backwards a few days in some hours.

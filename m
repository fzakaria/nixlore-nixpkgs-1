From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 08:30:04 +0000
Message-ID: <350736.c2434631055@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2434631055
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea, I’ve applied the comments. I was working out a clearer approach with less code duplication based on a fold, but then I realized that it’s not clear that the current behaviour is correct in all cases anyway, e.g. if you combine a `commit` update script that explicitly enumerates the changed files with a `silent` update script that expects the updater to infer the additional files it changes. Update scripts are a bit of a badly‐composing mess (see e.g. my inability to just reuse `finalAttrs.mitmCache.updateScript` in OpenJFX), I’m thinking about trying to rationalize the system for 25.05… (But thank you for adding these neat combinators!)

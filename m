From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loopwm: 1.1.1 -> 1.2.0
Date: Tue, 28 Jan 2025 05:31:19 +0000
Message-ID: <371732.c2617927863@nixpkgs.nixlore.dev>
In-Reply-To: <371732@nixpkgs.nixlore.dev>
References: <371732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371732#issuecomment-2617927863
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can open the app with the given env var by running
```
open -na "path/to/Loop.app" --env LOOP_SKIP_UPDATE_CHECK=1
```
I'm pretty sure if you modify anything in the app bundle you'll break the signature. I'm not sure how this app is usually launched, but you could create a script in `$out/bin` that runs open as described above. I suppose you could theoretically make a launcher app that just calls `open`, but it wouldn't be signed so I'm not sure that's an improvement

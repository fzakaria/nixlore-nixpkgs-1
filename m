From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: 7.1.32 -> 7.3.42
Date: Sun, 29 Dec 2024 18:10:33 +0000
Message-ID: <369145.c2564802567@nixpkgs.nixlore.dev>
In-Reply-To: <369145@nixpkgs.nixlore.dev>
References: <369145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369145#issuecomment-2564802567
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, yes, I even saw that some of the versions were pre‐releases but just forgot when deciding to try 7.3. I’ll put it at the actual latest stable 7.3. I believe that 7.3.43 is considered stable and production‐ready per https://github.com/apple/foundationdb?tab=readme-ov-file#getting-started, and 7.1 is in maintenance mode (until 7.5, presumably). https://apple.github.io/foundationdb/ seems to point to 7.3.57; do you have a pointer to where they’re recommending 7.1 as a default?

I’m not opposed to sticking on 7.1 either but we’ll either have to match their use of Clang (to hide the error) or effectively maintain compatibility for GCC 14 ourselves (which might not be too bad if the churn is low enough). It seemed like getting up to date early in the 25.05 cycle and dropping some of our patches would be preferable to doing that work, but as I’m not a FoundationDB user myself I don’t know how much churn upgrades cause.

(If we decide bumping to 7.3 makes sense, I’ll fix this to use 7.3.43.)

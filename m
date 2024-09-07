From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 02:35:18 +0000
Message-ID: <331150.c2335008954@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2335008954
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would have the effect of giving each release its own isolated config/state such that it is unaffected by other versions.
> It'd also allow for users to go back and forth testing old/new builds without needing to wipe the respective state each time.

The problem here is that the users are supposed to start modding a game in the App with the game folder(s) in a clean state.
If the App data is versioned, a user will have a non-clean game after an update, because files from the previous version will be in the game folder. The App will see this, and assume they are part of the base game; then the user will be in a not-so-good situation. [There are no diagnostics currently informing the user their initial state may not have been clean]

Sure, a CLI command could be made to un-manage all, and we can add per-version directories, but we're talking about 
a time period of around 2 months, or 3 version releases roughly. Given how close that is, I doubt such a short term stopgap measure is likely to be approved by those higher up (it's not up to me in this case).

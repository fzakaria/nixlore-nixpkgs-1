From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Sun, 13 Oct 2024 22:04:18 +0000
Message-ID: <333806.c2409168041@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2409168041
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ntlm_auth: /home/reloner/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/4gcggjvzrbywi92r66p6l15hckxng2q0-samba-4.20.1/lib/samba/libcommon-auth-private-samba.so)
`
The reason why this issue is happening is because the Lutris FHS that you are running doesn't install `jansson` as a dependency (I just checked). By default the WoW entry tries to prioritize the System's libraries and if it doesn't find something, it will fallback to the Lutris runtime. Since the runtime version is really old, you'll see that error. A PR should probably be created for the Lutris FHS to add it there...

Even so, based on my testing, fixing that version mismatch issue won't solve the mouse issue in WoW. From what I can tell (I'm not a WoW player), Nvidia isn't playing nice with with WoW for quite some time now: https://www.reddit.com/r/wow/comments/8y3p9a/comment/e2byicf/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
In my situation, the mouse reset issue was resolved by enabling rawMouseEnable in-game.

That being said, it would be extremely interesting to see what the Flatpak version is doing, but that is something to be done at a different time.

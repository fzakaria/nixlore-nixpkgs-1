From: "kastermester" <kastermester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Thu, 21 Nov 2024 18:11:08 +0000
Message-ID: <329135.c2491939334@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-2491939334
X-GitHub-Login: kastermester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way to unlock using a yubikey via FIDO2 without requiring pin or presence? As far as I can tell it is not possible to enroll such a key using systemd-cryptenroll with a yubikey (I'm using a Yubikey 5C NFC). I can enroll the key, and unlock it after boot just fine with FIDO2 + Yubikey, but not during boot. I don't know exactly where/how to get logs that can help show what is happening during boot. But the best guess I have is that something is not configuring the Yubikey for presence detection. I'm asked for a PIN, and then immediately after asked for the passphrase. I am never prompted for a presence verification. If I tab the Yubikey, then a whole bunch of text, around ~40 ish characters, (+ newline) is pasted, which I cannot see, and which is obviously NOT the passphrase I am then being prompted for.

Any help getting this working would be greatly appreciated, and if I can be of any help with logs, or testing, please let me know.

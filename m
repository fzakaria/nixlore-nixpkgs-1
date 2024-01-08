From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bootspec: do not render initrd secrets needlessly
Date: Mon, 08 Jan 2024 10:09:38 +0000
Message-ID: <278609.c1880705041@nixpkgs.nixlore.dev>
In-Reply-To: <278609@nixpkgs.nixlore.dev>
References: <278609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278609#issuecomment-1880705041
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunate, but there is not much that can be done here given that past generations have an old backend versions that will not recognize these new generation without `initrdSecrets`. 
I don't think that reverting is any good here as well because I don't see any other way that we have to actually correctly support the specifications of bootspec without resorting to that.
In order to make this situation less likely for users of the `23.11` channel, I suggest we only backport the changes to the `systemd-boot-backend.py` script, and they only get the new bootspecs when upgrading to `24.05`.

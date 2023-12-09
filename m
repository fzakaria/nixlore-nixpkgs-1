From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Sat, 09 Dec 2023 19:21:50 +0000
Message-ID: <273170.c1848632655@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-1848632655
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC this change will Nix to set its hardcoded default value.
See https://github.com/search?q=repo%3ANixOS%2Fnix%20getDefaultNixPath&type=code

If a system has not been manually cleaned after disabling `nix.channel.enable`, this will cause the old channel data to be used again.
For this reason I don't think this is a good workaround, unless you've removed the data.
Maybe it's good enough if the activation script put a big fat warning if it finds that the data still exists and tells the user that their option is ineffective until they remove it?

The actual root cause is in Nix. Unfortunately it's non-trivial because of implementation design, and legacy.
- https://github.com/NixOS/nix/issues/9574

cc @fricklerhandwerk

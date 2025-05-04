From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Dev Edition: Fails to set WM_CLASS correctly
Date: Sun, 04 May 2025 02:01:15 +0000
Message-ID: <404018.c2848907128@nixpkgs.nixlore.dev>
In-Reply-To: <404018@nixpkgs.nixlore.dev>
References: <404018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404018#issuecomment-2848907128
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`MOZ_APP_REMOTINGNAME` can be read [at run time](https://searchfox.org/mozilla-central/rev/4c065f1df299065c305fb48b36cdae571a43d97c/toolkit/xre/nsAppRunner.cpp#5987), but falls back to the value set [at compile time](https://searchfox.org/mozilla-central/rev/4c065f1df299065c305fb48b36cdae571a43d97c/toolkit/moz.configure#3345), which is what we do for our build.

I should test the unstable `firefox-devedition` to see if I see the same thing as you, but at least on 24.11 my `firefox-devedition` is associated with the correct icon. I'm on Wayland, though.

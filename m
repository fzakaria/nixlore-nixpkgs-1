From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Thu, 16 Jan 2025 14:45:29 +0000
Message-ID: <373539.c2595920486@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2595920486
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are welcome!

To Document this issue:
Can you execute `WAYLAND_DEBUG=1 jellyfinmediaplayer |& grep  set_app_id` and paste its output here?
(using the upstream version, not the PR one)

Question regarding this PR:
You substitute the entry of the `.desktop` file on linux and darwin. Does the file exist in darwin's $out directory?
Does MacOS use `.desktop` files?

General Note:
I'm not sure if using substituteInPlace here is the best approach.
Personally I'd go for reverting the (presumably breaking) PR and adding this as a patch.
However, we would have to check first if this works as expected on newer qt/wayland/x11 versions.

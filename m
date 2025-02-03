From: "Piecuuu" <Piecuuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glfw3-minecraft: Fix startup crash on Forge 1.20.1 on Wayland
Date: Mon, 03 Feb 2025 01:16:19 +0000
Message-ID: <378543.c2629688363@nixpkgs.nixlore.dev>
In-Reply-To: <378543@nixpkgs.nixlore.dev>
References: <378543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378543#issuecomment-2629688363
X-GitHub-Login: Piecuuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm. It seems like the game still crashes for me despite this patch. See https://mclo.gs/4MGLyrt

Yes, I see. This is a bug in the 1.20.1 branch in the FML. It's tied to the earlydisplay part, which is that window that appears while your mods are loading.
You can either disable it by going into `<minecraft dir>/config/fml.conf` and setting `earlyWindowControl` to `false`, which will disable the early window.
Or you could in theory also patch the actual earlywindow logic (which i have done for neoforge 1.20.1), but fiddling with patching libraries is complicated (although PrismLauncher makes it a lot easier)

EDIT: On the other hand, I think there can also be one more patch made to glfw to discard that specific error. It would probably need a new PR for that though.

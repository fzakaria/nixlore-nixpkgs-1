From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideband: init at 1.3.0
Date: Mon, 10 Feb 2025 00:14:59 +0000
Message-ID: <378373.c2646673669@nixpkgs.nixlore.dev>
In-Reply-To: <378373@nixpkgs.nixlore.dev>
References: <378373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378373#issuecomment-2646673669
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging sideband! A mini initial review:
1) `sideband -d` works on NixOS as is!
2) Running sideband with the UI enabled however currently fails. This is because `.kv` files that are needed for the app to work aren't included in the build. I'm not sure if this is because of some Nix sandboxing, but I've opened https://github.com/markqvist/Sideband/pull/72 upstream to look further into it. Applying this patch via a `patches` fixes this and sideband with the UI loads fine.
3) Kivy tries to find `xclip` or `xsel`, if you don't have any of these installed some errors get printed on the logs. Setting [xclip/xsel as a dependency with this patch](https://gist.github.com/Erethon/011b0c0529100831ebcf1c028d9e13e5) fixes this, but I'm not sure if this should be done on Sideband or on the Kivy package instead.

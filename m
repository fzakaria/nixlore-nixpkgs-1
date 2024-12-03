From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.webtorrent-mpv-hook: 1.4.1 -> 1.4.4
Date: Tue, 03 Dec 2024 17:17:22 +0000
Message-ID: <350461.rc1868116140@nixpkgs.nixlore.dev>
In-Reply-To: <350461.patch.dd8cd28bd934@nixpkgs.nixlore.dev>
References: <350461@nixpkgs.nixlore.dev> <350461.patch.dd8cd28bd934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350461#discussion_r1868116140
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
> @@ -4,18 +4,79 @@
> [...]
> +          --replace-fail 'datachannel-static' 'datachannel'
> +      sed -i '2ifind_package(plog)' CMakeLists.txt
> +
> +      # don't fetch node headers
> +      substituteInPlace node_modules/cmake-js/lib/dist.js \
> +          --replace-fail '!this.downloaded' 'false'
> +
> +      npm rebuild --verbose

Could you add a comment explaining why `npm rebuild` needs to be run before the `buildPhase`?

I'm again not an npm-in-nixpkgs expert, so I'd naively expect the `buildPhase` to run exactly that (and people looking at that file in the future aren't unlikely to ask the same question)

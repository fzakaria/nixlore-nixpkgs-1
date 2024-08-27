From: "dxwil" <dxwil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 21:21:52 +0000
Message-ID: <337261.c2313602221@nixpkgs.nixlore.dev>
In-Reply-To: <337261@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#issuecomment-2313602221
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure if I understand the question correctly, but to get `chromium` with `enableWideVine = true` from your local nixpkgs checkout, you can use
> 
> ```shell
> NIXPKGS_ALLOW_UNFREE=1 nix-build -E "(import ./. {}).chromium.override { enableWideVine = true; }"
> ```

 [This](https://github.com/NixOS/nixpkgs/blob/d0e1602ddde669d5beb01aec49d71a51937ed7be/pkgs/applications/networking/browsers/chromium/default.nix#L81C3-L93C1) is the part that's responsible for enabling widevine in chromium, it would fetch `${widevine-cdm}` from upstream. How can I make it use a locally built version of widevine because upstream does not support aarch64, and would that also require for me to rebuild chromium?

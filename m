From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mar1d: unbreak aarch64
Date: Mon, 28 Apr 2025 14:47:49 +0000
Message-ID: <402274.rc2063829981@nixpkgs.nixlore.dev>
In-Reply-To: <402274.rc2063542495@nixpkgs.nixlore.dev>
References: <402274@nixpkgs.nixlore.dev> <402274.rc2063542495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402274#discussion_r2063829981
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mar1d/fix-aarch64.patch b/pkgs/by-name/ma/mar1d/fix-aarch64.patch
> @@ -0,0 +1,45 @@
> [...]
> ++++ b/src/visual_sounds.c
> +@@ -921,6 +921,9 @@ void vs_mainPlay(int snd) {
> + }
> + 
> + void vs_mainStop() {
> ++  if (vs_mainVisual == SND_none) {
> ++    return;
> ++  }

I've left some short explanations in the upstream PR. `vs_mainStop` can be called without first calling `vs_mainStart` and in this case `vs_mainVisual` is -1 so `vs_sounds[vs_mainVisual].cur = NULL` causes undefined behavior due to out of bounds write.

In my case this manifested in overwriting `au_waiting` with 0 so I couldn't move since the game loop logic was blocked waiting for `au_waiting` being set to -1.

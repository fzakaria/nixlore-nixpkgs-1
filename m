From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mar1d: unbreak aarch64
Date: Mon, 28 Apr 2025 12:20:54 +0000
Message-ID: <402274.rc2063542495@nixpkgs.nixlore.dev>
In-Reply-To: <402274.patch.caeba35f3b47@nixpkgs.nixlore.dev>
References: <402274@nixpkgs.nixlore.dev> <402274.patch.caeba35f3b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402274#discussion_r2063542495
X-GitHub-Login: Radvendii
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

Why is this needed? Does setting `vs_sounds[vs_mainVisual].cur = NULL` cause problems?

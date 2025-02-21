From: "Skarlett" <Skarlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: /run/opengl-driver/lib/gbm/dri_gbm.so not available
Date: Fri, 21 Feb 2025 22:38:39 +0000
Message-ID: <368379.c2675760095@nixpkgs.nixlore.dev>
In-Reply-To: <368379@nixpkgs.nixlore.dev>
References: <368379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368379#issuecomment-2675760095
X-GitHub-Login: Skarlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I settled on `makeWrapper --set GBM_BACKEND nvidia-drm` for derivations that are looking for this file. Hope this helps anyone else running into this issue. 

If you're running something other than nvidia, the env var `GBM_BACKEND` prefixes the `.so` file for lookup.

This shouldn't be done in nixpkgs, but if you're rolling your own packages it seems like a fine work-around for now.

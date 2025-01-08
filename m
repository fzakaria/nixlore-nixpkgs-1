From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 08 Jan 2025 15:48:49 +0000
Message-ID: <372135.c2578008610@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2578008610
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-shell -p virtualglLib --command "eglinfo -e"

The output of that command is unrelated to the nvidia driver. Like you guessed those warnings are associated with the `llvmpipe` egl driver.

- So then the question becomes why osu is selecting the llvmpipe driver when using the wayland driver.
- Setting the renderer to `Vulkan (experimental)` removes the warning and results in higher FPS on my machine, so if you observe similar behavior then it appears the wayland EGL backend is selecting the wrong driver.

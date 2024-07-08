From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia vaapi drivers accessing wrong device
Date: Mon, 08 Jul 2024 21:53:38 +0000
Message-ID: <324553.c2215412796@nixpkgs.nixlore.dev>
In-Reply-To: <324553@nixpkgs.nixlore.dev>
References: <324553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324553#issuecomment-2215412796
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running `nix-shell -p libva-utils --run 'NVD_LOG=1 NVD_MAX_INSTANCES=10 WAYLAND_DEBUG=1 vainfo'`

Because I'm pretty sure the wrong DRM node is being provided by wayland and the nvidia driver can't really do anything about that if you force it to be loaded.

Essentially the error is being forced by `libva info: User environment variable requested driver 'nvidia'`

From: "ericpeden" <ericpeden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Mon, 09 Jun 2025 09:42:39 +0000
Message-ID: <400425.c2955258484@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-2955258484
X-GitHub-Login: ericpeden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, also using wayland and an Nvidia card. A workaround for [rendering issues with osu](https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2578204201) worked for me here: setting `__EGL_VENDOR_LIBRARY_FILENAMES` as mentioned in that issues, i.e. 
```commandline
env __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json plexamp
```

allows plexamp to launch successfully.

Not suggesting this as a suitable fix, but it's a usable workaround until the [seemingly pervasive EGL problems](https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2845419562) can be worked out.

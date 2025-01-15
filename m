From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Wed, 15 Jan 2025 20:59:23 +0000
Message-ID: <372249.c2593922850@nixpkgs.nixlore.dev>
In-Reply-To: <372249@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#issuecomment-2593922850
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to initialize gtk backend!: BoolError { message: "Failed to initialize GTK", filename: "/build/readest-0.9.5-vendor.tar.gz/gtk/src/rt.rs", function: "gtk::rt::init", line: 141 }

My bad, the `DISPLAY` variable was unset, as I started readest from a tmux pane that I created via ssh. Now the GUI opens but it doesn't render and I see the following error many times:

> AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer

According to https://github.com/tauri-apps/tauri/issues/9304, it's an nvidia issue, and a workaround for it is setting the environment variable `WEBKIT_DISABLE_DMABUF_RENDERER`. In nixpkgs there are 2 instances of this variable so potentially other people can run into this when trying to use readest. I suggest setting it for this package, for reference: https://github.com/NixOS/nixpkgs/blob/b3aa86e4626d2d38eb857766a62e7bac78636fd5/pkgs/by-name/ci/cinny-desktop/package.nix

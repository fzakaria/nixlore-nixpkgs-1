From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-desktop-portal-hyprland-1.3.3
Date: Sun, 01 Sep 2024 15:29:13 +0000
Message-ID: <338809.c2323395810@nixpkgs.nixlore.dev>
In-Reply-To: <338809@nixpkgs.nixlore.dev>
References: <338809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338809#issuecomment-2323395810
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is fixed by https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/2425e8f541525fa7409d9f26a8ffaf92a3767251

For some reason `wayland-scanner` has a pkg-config that defines that it has a non-existent include directory, which cmake then later chokes on since it declares it has a dependency on `wayland-scanner` as a package, not a tool.

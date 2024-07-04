From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oboete: init at 0.1.2
Date: Thu, 04 Jul 2024 12:25:00 +0000
Message-ID: <324537.rc1665637227@nixpkgs.nixlore.dev>
In-Reply-To: <324537.rc1665623498@nixpkgs.nixlore.dev>
References: <324537@nixpkgs.nixlore.dev> <324537.rc1665623498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324537#discussion_r1665637227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  meta = {
> +    description = "A simple flashcards application for the COSMIC™ desktop written in Rust";
> +    homepage = "https://github.com/mariinkys/oboete";
> +    changelog = "https://github.com/mariinkys/oboete/releases/tag/${version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    platforms = lib.platforms.linux;

Good question. I set the plarforms to linux only because this is the case for other cosmic-apps.

Trying to build it nonetheless on darwin gives:
```
  --- stderr
  thread 'main' panicked at /private/tmp/nix-build-oboete-0.1.2.drv-0/cargo-vendor-dir/wayland-sys-0.31.2/build.rs:10:47:
  called `Result::unwrap()` on an `Err` value: 
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=<HUGE PATH> PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW
_SYSTEM_CFLAGS=1 pkg-config --libs --cflags wayland-client

  The system library `wayland-client` required by crate `wayland-sys` was not found.
  The file `wayland-client.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
```

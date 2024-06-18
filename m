From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nautilus-admin
Date: Tue, 18 Jun 2024 07:16:13 +0000
Message-ID: <298732.c2175351556@nixpkgs.nixlore.dev>
In-Reply-To: <298732@nixpkgs.nixlore.dev>
References: <298732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298732#issuecomment-2175351556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fairly easy to package with `nix-init`.

Though there are some issues that will need to be resolved:

- The installation path is wrong, it should say `datadir` instead of `prefix` (see https://gitlab.gnome.org/GNOME/nautilus-python#running-extensions):
  https://github.com/nautilus-extensions/nautilus-admin/blob/654a3c7f4232fdb468005adf358c3c0d74af9d86/meson.build#L14
- We need to use non-absolute paths to rely on `PATH` since we do not support FHS.
  https://github.com/nautilus-extensions/nautilus-admin/blob/654a3c7f4232fdb468005adf358c3c0d74af9d86/meson.build#L23-L24

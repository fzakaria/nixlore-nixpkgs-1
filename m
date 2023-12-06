From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simple-scan: FileChooser dialog causes crash when saving
Date: Wed, 06 Dec 2023 08:50:37 +0000
Message-ID: <271991.c1842447878@nixpkgs.nixlore.dev>
In-Reply-To: <271991@nixpkgs.nixlore.dev>
References: <271991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271991#issuecomment-1842447878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that is pretty interesting – looks like the crash is actually deep in GLib. 

Could you please try again with `gtk3` and `glib` debug symbols?

`NIX_DEBUG_INFO_DIRS=$(nix-build -A gtk3.debug)/lib/debug:$(nix-build -A glib.debug)/lib/debug`

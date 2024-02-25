From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Sun, 25 Feb 2024 04:15:42 +0000
Message-ID: <277255.c1962807692@nixpkgs.nixlore.dev>
In-Reply-To: <277255@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#issuecomment-1962807692
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make sure there is no nix store path in the desktop file. DEs like gnome tend to copy these files to a separate folder to remember them as startup applications, meaning the store path will become outdated.

Fixed, using a wrapper script instead of a symlink so that OutFox isn't confused on where to find supporting files without needing to set Path in the desktop entry. This also fixed `nix run`, which currently doesn't work for the StepMania derivation.

> Your `chmod -x` is also too aggressive, as several shared object files (`.so`, kinda like `.dll` on windows) are marked as non-executable. Please limit the chmod to the previously mentioned path.

Fixed.

From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins fail with error: Jetbrains IDEs with build 241.17890.1 are not in nixpkgs. Try update_plugins.py with --with-build
Date: Wed, 18 Dec 2024 11:10:35 +0000
Message-ID: <366062.c2551038868@nixpkgs.nixlore.dev>
In-Reply-To: <366062@nixpkgs.nixlore.dev>
References: <366062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366062#issuecomment-2551038868
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`update_plugins.py` has a `--with-build` option which could be used to supply the source versions, it was probably done this way in the past. The README isn't super clear on this, we should probably update that. But ideally the update script should just include the source build ID as well. Simple solution could be to add the source build IDs to a JSON file as well and read that in the Nix files and the update script.

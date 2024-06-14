From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Fri, 14 Jun 2024 07:30:10 +0000
Message-ID: <310234.c2167409894@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2167409894
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for a good report!

From the definition of `addOpenGLRunpath`, I think the current hashcat package _should_ have worked as is, but I am not really sure if it's a bug or if I got something wrong.
It looks like at least some other applications run`addOpenGLRunpath` on the shared libraries: https://github.com/NixOS/nixpkgs/blob/47b604b07d1e8146d5398b42d3306fdebd343986/pkgs/development/python-modules/tensorflow/default.nix#L565-L569 We only run it on the one executable, but our hashcat libraries in `$out/share` don't seem to reference libcuda directly(?).

Alternatively, some programs, like https://github.com/NixOS/nixpkgs/blob/e5a9c059efe2fae982ffdd555d9b7ae677fde76f/nixos/modules/services/misc/plex.nix#L179 just put opengl-drivers in the LD_LIBRARY_PATH like we did in the comments above. Maybe it would be okay to simply make change you tested permanent?
I don't think I see a problem with "hard coding" `/run/opengl-driver/lib` like this.

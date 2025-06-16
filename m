From: "bclindner" <bclindner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_decent-sampler:_ardour_won=E2=80=99t_import_it?=
Date: Mon, 16 Jun 2025 19:38:48 +0000
Message-ID: <413200.c2977870826@nixpkgs.nixlore.dev>
In-Reply-To: <413200@nixpkgs.nixlore.dev>
References: <413200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413200#issuecomment-2977870826
X-GitHub-Login: bclindner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #349256 and #416829. It's a problem with the "static" version of decent-sampler itself still dynamically linking certain libraries. In ardour's case, multiple of those shared libraries aren't accessible at runtime - `libnghttp2` is the main culprit but I'm guessing freetype is also missing in ardour's case, maybe more.

The only fix is to have the dev of Decent Sampler statically link those libraries or make those libraries accessible to the VST in Ardour's environment. In my issue (#416829) I just wrote an overlay for REAPER to fix the problem while awaiting an actual upstream fix; for ardour, attempting to add `freetype` and `libnghttp2` to ardour's `buildInputs` and `runtimeDependencies` didn't work, guess that's more of a Q for the ardour package maintainers.

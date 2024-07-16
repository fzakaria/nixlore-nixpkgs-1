From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua dependencies not seen for vim plugins built with buildNeovimPlugin
Date: Tue, 16 Jul 2024 06:44:28 +0000
Message-ID: <318925.c2230142171@nixpkgs.nixlore.dev>
In-Reply-To: <318925@nixpkgs.nixlore.dev>
References: <318925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318925#issuecomment-2230142171
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it out. You can in fact add it to propagatedBuildInputs instead of dependencies in [the overrides file](https://github.com/teto/nixpkgs/blob/665f3f694bfc6c2f3a95a98b1abf71d2961879bb/pkgs/applications/editors/vim/plugins/overrides.nix#L868-L870) and it still works.

Maybe I can go through and move all the non-plugin dependencies in the dependencies lists in that file into propagatedBuildInputs so that they no longer show up in the packDir? or would that make vim users mad and break their stuff? (its 2000 lines though it would probably take a while XD)

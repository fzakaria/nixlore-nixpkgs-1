From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua dependencies not seen for vim plugins built with buildNeovimPlugin
Date: Tue, 16 Jul 2024 04:04:00 +0000
Message-ID: <318925.c2229969058@nixpkgs.nixlore.dev>
In-Reply-To: <318925@nixpkgs.nixlore.dev>
References: <318925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318925#issuecomment-2229969058
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im just trying to figure out how a plugin author would go about declaring these. Would you just put it in dependencies in overrides.nix? [So, this dependencies list is what is added to propagated-build-inputs by this change?](https://github.com/teto/nixpkgs/blob/665f3f694bfc6c2f3a95a98b1abf71d2961879bb/pkgs/applications/editors/vim/plugins/overrides.nix#L868-L870)

Or is jsregexp also declared somewhere else as a propagatedBuildInput and thats just extra and can be removed now? Because things in dependencies list are also added to the packDir

Would it find it if it was added to propagatedBuildInputs list INSTEAD of dependencies list? That way propagatedBuildInputs could be declared without also adding them to the packDir if they arent a plugin?

If so, should we move the jsregexp from dependencies list into a propagatedBuildInputs list so that it doesnt show up in pack/*/start despite not being a plugin?

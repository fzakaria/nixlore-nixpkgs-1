From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update archipelago
Date: Mon, 14 Jul 2025 14:35:12 +0000
Message-ID: <424980.c3069845639@nixpkgs.nixlore.dev>
In-Reply-To: <424980@nixpkgs.nixlore.dev>
References: <424980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424980#issuecomment-3069845639
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I'm not sure what the best way to go about doing that is, especially as removing a package from`all-packages.nix` would be a breaking change.
> 
> @pyrox0 Since you're listed as a maintainer of `archipelago-minecraft` maybe you can give me some guidance here, and teach a new nixpkgs contributor how to handle this sort of thing.

Sure! If you just remove it from all-packages.nix, that's fine. Then(in the same commit) add an entry to `pkgs/top-level/aliases.nix` with a `throw` call(see other packages in the file for how to do it) detailing why the package was dropped. Finally(still in the same commit), add an entry to the release notes(specifically `nixos/doc/manual/release-notes/rl-2511.section.md`) under the "Backwards Incompatibilities" section, noting that the `archipelago-minecraft` package has been dropped, and again detail the reason, like other entries in that file. Hope this makes sense, I'm glad to detail any other changes if you would like!

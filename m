From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: allow dependencies on other VSCode extensions
Date: Wed, 11 Sep 2024 11:28:58 +0000
Message-ID: <331738.c2343373845@nixpkgs.nixlore.dev>
In-Reply-To: <331738@nixpkgs.nixlore.dev>
References: <331738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331738#issuecomment-2343373845
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj
(please excuse my knowledge of syntax and terminology, I'm a beginner with nix)

yes, I'd like to add a (or multiple) `pkgs.vscode-extension` as a dependency of another `pkgs.vscode-extension`.
You'd only add direct deps, but in the end, you could re-create the tree

a bit of reference:
https://github.com/GsakuL/mynix/blob/main/modules/home/programs/vscode/default.nix

I know my case it's HM, but my idea should work similar.y My (very primitive) idea would be:
- list the required extensions in the extension definition
- maybe have a "magic" expression
  - not sure how "breaking-change"-friendly that would be, so maybe like `pkgs.vscode-extensions-with-dependencies`
  - or a config flag?
- this expression then creates lists, which include the main extension itself and its direct dependencies
- this expression would probably have to be recursive(?) so all sub-dependencies could be resolved
- in the end, flatten the list (like i do in my config)
  - not sure if this could be type-annotated tho

Or maybe something like `pkgs.vscode-extensions.<author>.<extension>.with-dependencies` which returns like `[ self ] ++ self.depencencies` (i hope you understand what i mean by that, even if the syntax is wrong). If there are no dependencies, than it should not error. (because of the " self + ..." meaning(?)
But this would require one to update more of their configuration more that "just a flag", or just a let-definition (like in my case).

Not sure if it would be "nice in general" if this "dependencies-feature" should be Optional, whichever implementation.
Since, when someone updates one extension, all connected ones may be in the need of an update themself. Which is the case now also, but now it might be "silently failing" depending on the collection of extensions installed by a user (no build errors, but runtime errors in vscode)

Do you understand what I intended with my description? Otherwise maybe i could work out some "minimal working example"/proof-of-concept, but I'd probably need more time at this.

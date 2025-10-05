From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Add "Ignore Patterns" option to Syncthing folders
Date: Sun, 05 Oct 2025 11:46:53 +0000
Message-ID: <268282.c3369001504@nixpkgs.nixlore.dev>
In-Reply-To: <268282@nixpkgs.nixlore.dev>
References: <268282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268282#issuecomment-3369001504
X-GitHub-Login: zorrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR (#353770) that adds this feature and I hope to get it merged soon. You can help out by reviewing the changes and by using it in your own config and telling me about issues you find.

You can try out the changes like so:
- Download the PR version from [here](https://github.com/zorrobert/nixpkgs/blob/syncthing/nixos/modules/services/networking/syncthing.nix), call it something like `custom-syncthing.nix`
- Add the file to your nix config and include using `imports = [ ./custom-syncthing.nix ];`
- Disable the nixpkgs syncthing service: `disabledModules = [ "services/networking/syncthing.nix" ];`
- You should be able to use the option `folders.<name>.ignorePatterns` now

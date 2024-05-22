From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: attribute 'inputs' missing.
Date: Wed, 22 May 2024 13:45:57 +0000
Message-ID: <312026.c2124841933@nixpkgs.nixlore.dev>
In-Reply-To: <312026@nixpkgs.nixlore.dev>
References: <312026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312026#issuecomment-2124841933
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I had this same issue as you where I tried to pass `inputs` to `extraSpecialArgs`. This comment helped though: https://github.com/nix-community/home-manager/issues/1698#issuecomment-832545025

Basically, instead of passing `inputs` broadly, just inherit the specific inputs you would like:
```nix
{
	inputs = {
		apple-fonts = { #... };
	};
	outputs = {self, nixpkgs, home-manager, apple-fonts, ...} @ inputs: nixosConfigurations = {
		user = nixpkgs.lib.nixosSystem {
			modules = [
				home-manager.nixosModules.home-manager {
					home-manager.extraSpecialArgs = {inherit apple-fonts;};
				}
			];
		};
	};
}
```

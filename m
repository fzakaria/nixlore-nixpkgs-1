From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.simplekv: fix inputs
Date: Mon, 10 Mar 2025 13:25:40 +0000
Message-ID: <388393.rc1987280965@nixpkgs.nixlore.dev>
In-Reply-To: <388393.rc1986313079@nixpkgs.nixlore.dev>
References: <388393@nixpkgs.nixlore.dev> <388393.rc1986313079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388393#discussion_r1987280965
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
> @@ -26,8 +26,9 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> -  dependencies = [
> -    dulwich
> +  dependencies = [ dulwich ];

`dulwich` is no more important here than, say, `redis` is. Preferring one over the other because your client requires it is frankly being lazy.

I have spelled my opinions about this out [here](https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2659938481), but will repeat a bit: 

simplekv is doing the "python thing" and saying that everything is optional because no one subset is required for any particular user's requirements. I don't want dulwich as I don't require it, but @fabaff shouldn't need redis if they don't require it either.

I think that if we could do grouped dependencies in optional-dependencies, everything should be in optional-dependencies. Since we cannot, I think it makes sense to leave that completely empty, remove pytestCheckHook from `dependencies` (as is done here) and rely on the consumer to know how this library works (this is a common pattern in python code and I think it makes sense to map it this way). 

However, I recognize the incorrectness of this and would also be fine moving everything into optional-dependencies. It's more work for little gain, but it is the right thing to do in the Nix space. 

We should not be adding dulwich like this though. It is wrong from both nix's point of view and from python's.

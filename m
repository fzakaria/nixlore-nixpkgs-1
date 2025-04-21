From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 21 Apr 2025 20:26:12 +0000
Message-ID: <400417.c2819436412@nixpkgs.nixlore.dev>
In-Reply-To: <400417@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#issuecomment-2819436412
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FKouhai 
> and for new packages we usually place them in: pkgs/by-name/ in your case should be under pkgs/by-name/SU/sui/

I noticed that requirement and already made the change, the latest commit of the branch moved the file to `pkgs/by-name/su/sui/package.nix` and got rid of the change in all-packages. Please let me know if you see it in the changed files.

> another thing I've taken a look at how the package is defined, could you instead of fetching from the package from the release, build it using the proper nix expressions/helpers i.e of a PR that builds a rust binary #399316

Sorry if I wasn't clear but currently building Sui from source is blocked by the way buildRustPackage handles some git edge cases, for which there is no available solution in Nix yet.  

You can take a look at #282798, #303467 see what I mean. Thus I opted for a binary approach in the meantime.

From: "hariroshan" <hariroshan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parcel doesn't work
Date: Mon, 21 Oct 2024 14:30:46 +0000
Message-ID: <350139.c2426856621@nixpkgs.nixlore.dev>
In-Reply-To: <350139@nixpkgs.nixlore.dev>
References: <350139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350139#issuecomment-2426856621
X-GitHub-Login: hariroshan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nyarly, 
>To solve this, look for optionalDependencies in the package-lock.json, copy the correct versions of the packages to the package.json and run node2nix.

The answer was in this comment https://github.com/NixOS/nixpkgs/issues/278462#issuecomment-1880419394

open `package-lock.json` and find `parcel` object. Within that, you'll find `optionalDependencies`.

Basically you have to mention all or some of the dependencies with the `WARNING: cannot pinpoint dependency` in the `package.json` either in dependencies or in devDependencies.

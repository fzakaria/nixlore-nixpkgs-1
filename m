From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shipwright: 8.0.6 -> 9.0.2, update darwin dependencies and use applyPatches, include git build details, fix dev builds
Date: Tue, 22 Apr 2025 21:14:28 +0000
Message-ID: <395867.c2822499495@nixpkgs.nixlore.dev>
In-Reply-To: <395867@nixpkgs.nixlore.dev>
References: <395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395867#issuecomment-2822499495
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @qubitnano Hmm one other thing I happened to think of is I wonder if we should be using the same approach for replacing `@CMAKE_PROJECT_VERSION@` in the `Info.plist` here as is done for `--port-ver` now.
> 
> https://github.com/NixOS/nixpkgs/blob/10d91c0f2fb83586c91579ee5981c14f174b237e/pkgs/by-name/sh/shipwright/package.nix#L242
> 
> I don't think it's necessary since it still seems to run fine on darwin regardless so I'm wondering if this is just a purely informational version number and isn't used at runtime like the `--port-ver`. Not sure what's best here.
> 
> EDIT: Checked and it looks like it's just showing up when you right click on the app under "Version" if you click "Get Info" so I think it's not a big deal.

Not that familiar with macOS but yes that file seems to just be for packaging metadata such as when searching with Finder. It's probably useful to keep the git version if one is overriding. But then again [Apple also states these fields  should be 3 period separated integers](https://developer.apple.com/documentation/bundleresources/information-property-list/cfbundleshortversionstring). @matteo-pacini what do you suggest, is this good to go?

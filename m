From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Thu, 05 Sep 2024 03:16:18 +0000
Message-ID: <319126.c2330515309@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2330515309
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like amdgpu has a conflict with unl0kr regardless.

I will add that I had a similar issue before with nvidia/i915 and early DRM, unl0kr would not start, so maybe this is not just a conflict with unl0kr and amdgpu. I have only tested this on 1 device, and it has hybrid graphics, so I was not sure if it was an isolated case. Interesting!

> I'll probably step up as the maintainer since I want to add the much needed configuration feature (for themes and hacks) and because I actively use unl0kr on at least two of my devices.
> 
> FYI, having the config there is not enough, especially since unl0kr can't read it at boot (seems like a huge oversight, but then again NixOS has ways to work around this, which I've used and tested. All that remains is to translate my imperative crud to something declarative and stateful)

I have been successfully using [a small module](https://github.com/Electrostasy/dots/blob/8877ae63da7c9aab676eef8c7fcf8f993a6ee84b/modules/unl0kr-settings/default.nix) to add config file support (used [like this](https://github.com/Electrostasy/dots/blob/3d16dab0bc12701e5a6c2bd00d6c8a72ff610b35/hosts/mercury/default.nix#L73-L82)), but adding extra commandline flags required more work. Having support for it in the official module would be huge.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 06 Jun 2024 13:44:18 +0000
Message-ID: <268378.rc1629579823@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617940236@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617940236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1629579823
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix

I'll try to stick to this thread now.

>  ComfyUI cares about the file names - particularly the extensions

I see. Canonicalizing names ad hoc like you do is surely one way to go. Ideally we'd want this canonicalization scheme to be stable (as in, we'd rather choose one and never change it). An alternative could be to use plain fetchurl and then symlink the artifacts in a separate derivation.

>  need ... some sort of auth token

It appears that bearer-based authentication support in fetchurl is something that already came up outside this PR (e.g. https://discourse.nixos.org/t/how-to-fetchurl-with-credentials/11994). I think it may be a bit out of scope for this PR to be taking care of this: this probably belongs in fetchurl itself, and the comfyui code should better be oblivious as to whether fetching the artifact involved any authentication. 

Maybe we should have a closer look at this and open a tracking issue

> This would be a path to the file, so it wouldn't be in your Nix store

Note that this would require special configuration on the host side, like `extra-sandbox-paths`. 

>  Is there a general pattern established on how to get files named from fetchurl?

Note that custom names affect hashes too.

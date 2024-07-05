From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Fri, 05 Jul 2024 14:01:24 +0000
Message-ID: <324614.c2210935840@nixpkgs.nixlore.dev>
In-Reply-To: <324614@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#issuecomment-2210935840
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure where the inconsistency comes from here directly, but possibly its something that could be addressed.

when defining the hostPlatform in the configuration one has to do like
```nix
nixpkgs.hostPlatform.system = "x86_64-linux";
```
But one can also be more specific like
```nix
nixpkgs.hostPlatform  = { system = "x86_64-linux"; gcc.arch = "x86-64-v3"; }; 
```
_(edit: or is that no longer a thing? havent used it for a while?)_


whilst we are here passing `{ hostPlatform  = "x86_64-linux"; }`, i find it absolut confusing that one time the hostPlatform is a complex object that has a system and on the other variant it is directly defining the system.

And we should possibly try to avoid to use the same "word" for different things/types to no increase the already confusing situation about `system` vs `hostPlatform` that get asked from time to time on some community platforms (which to set when and why).
To i highly appreciate that you try to work on that :slightly_smiling_face: 

Might it be reasonable to pass the same type that is used when defining it in the config itself?

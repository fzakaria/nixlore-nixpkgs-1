From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-meta: update to 0.4.0
Date: Wed, 18 Sep 2024 17:38:52 +0000
Message-ID: <342374.c2359055064@nixpkgs.nixlore.dev>
In-Reply-To: <342374@nixpkgs.nixlore.dev>
References: <342374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342374#issuecomment-2359055064
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to test this, but running into an issue with libolm being marked as insecure.
> 
> I added this to my system .nix configuration:
> 
> ```
> nixpkgs.config.permittedInsecurePackages = [ "olm-3.2.16" ];
> ```
> 
> But when I build, I still get the following message:
> 
> ```
> error: Package ‘olm-3.2.16’ in /nix/store/va8pfd91qy9zizlfgrnnsapwyg21fyaj-source/pkgs/development/libraries/olm/default.nix:26 is marked as insecure, refusing to evaluate.
> ```
> 
> Any tips?

How are you testing/building it? If you're doing `nix-build/nix build/nix shell`, etc. then you could do something like `NIXPKGS_ALLOW_INSECURE=1`, if however you've patched your nixpkgs and is building with this commit in, then it seems like what  you added is fine. But needs more information.

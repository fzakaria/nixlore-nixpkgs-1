From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Tue, 03 Dec 2024 02:13:35 +0000
Message-ID: <350069.c2513389756@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2513389756
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you accessing the package? I'm just simply adding the package.nix to my configuration and using callPackage on it

I'm calling your fork of nixpkgs in an overlay in my flake then using the overlayed package. I mentioned it earlier in the thread [here](https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509594972)
 
> I don't think "auto" is a supported value for the encoder and codec. Just remove those lines to use auto. It also says you don't have nvenc support compiled (You probably are aware already) but that shouldn't stop it from working if the config is set to auto. Try removing the encoder and codec lines and see if that works at all

Ah, that would make sense, that was me knowing that wivrn can auto select and interpreting it in the wrong way lmao. I still can't compile nvenc since I'm using your fork, I can't edit the package and I just haven't gotten round to figuring out a way to get the missing flag that @NovaViper figured out into my own configs. I will at some point. 

Just tested and yeah removing the encoder and codec settings finally lets it work, it does just set the option to auto by default. all I need now is to just get nvenc working and all the issues will be solved

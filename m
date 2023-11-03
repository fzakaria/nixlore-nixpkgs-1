From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm 1.14.6 -> 1.15
Date: Fri, 03 Nov 2023 14:22:23 +0000
Message-ID: <263659.c1792526657@nixpkgs.nixlore.dev>
In-Reply-To: <263659@nixpkgs.nixlore.dev>
References: <263659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263659#issuecomment-1792526657
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Please reword the commit to start with `clifm:`, otherwise ofborg doesn't understand it. :)
> > > Also the shebangs in `$out/share/clifm/tools/` don't work on nixos, consider patching `#!/usr/bin/python3` to `#!/usr/bin/env python3`
> > 
> > 
> > I changed the commit message. Thank you for pointing that out. I have no idea how to patch the python shebang though. Would be grateful for any help with that.
> 
> not sure what the OP has in mind but adding `python3` to the args and buildInputs will enable patchShebangs to work. though if those scripts are run for the build -- the python ones look like they are related to manpages -- might need to add
> 
> ```
>   postPatch = ''
>     patchShebangs misc/tools
>   ''; 
> ```

Thank you. I was playing around with patchShebangs, but missed that I had to add python3 to buildInputs and args. After I did that, I checked if manually invoking patchShebangs was necessary at all and it's not. Everything gets automatically patched without manually specifying the python scripts. 

Seems like things are working fine now.

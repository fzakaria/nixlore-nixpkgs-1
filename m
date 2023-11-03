From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm 1.14.6 -> 1.15
Date: Fri, 03 Nov 2023 13:53:49 +0000
Message-ID: <263659.c1792478651@nixpkgs.nixlore.dev>
In-Reply-To: <263659@nixpkgs.nixlore.dev>
References: <263659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263659#issuecomment-1792478651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please reword the commit to start with `clifm:`, otherwise ofborg doesn't understand it. :)
> > Also the shebangs in `$out/share/clifm/tools/` don't work on nixos, consider patching `#!/usr/bin/python3` to `#!/usr/bin/env python3`
> 
> I changed the commit message. Thank you for pointing that out. I have no idea how to patch the python shebang though. Would be grateful for any help with that.

not sure what the OP has in mind but adding `python3` to the args and buildInputs will enable patchShebangs to work. though if those scripts are run for the build -- the python ones look like they are related to manpages -- might need to add

```
  postPatch = ''
    patchShebangs misc/tools
  ''; 
```

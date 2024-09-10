From: "Green-Sky" <Green-Sky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Tue, 10 Sep 2024 09:15:56 +0000
Message-ID: <293017.c2340116318@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2340116318
X-GitHub-Login: Green-Sky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can fix that with the following:
> > ```diff
> > -  makeFlags = kernel.makeFlags ++ [
> > -    "KERNELRELEASE=${kernel.modDirVersion}"
> > -    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> > -    "INSTALL_MOD_PATH=$(out)"
> > -  ];
> > +  makeFlags = lib.filter
> > +    (flag: lib.head (lib.strings.splitString "=" flag) != "O")
> > +    (kernel.makeFlags ++ [
> > +      "KERNELRELEASE=${kernel.modDirVersion}"
> > +      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> > +      "INSTALL_MOD_PATH=${placeholder "out"}"
> > +    ]);
> > ```
> 
> Will fix

Im also running into this issue.

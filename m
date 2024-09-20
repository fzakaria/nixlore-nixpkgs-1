From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.*: Add devExtraCmakeFlags parameter
Date: Fri, 20 Sep 2024 08:13:49 +0000
Message-ID: <342040.c2363128958@nixpkgs.nixlore.dev>
In-Reply-To: <342040@nixpkgs.nixlore.dev>
References: <342040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342040#issuecomment-2363128958
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews!

> `globalCmakeFlags`? idk. 

The word 'global' is probably too strong since it might imply 'beyond the llvm packageset' or 'influencing the cmake flags of other projects', which this is not. My thinking of including 'dev' in the name was to discourage general use. (Although if one were found, it could be renamed).

> as it is a no-op my preference is to usually delete code that does nothing.

There are lots of things which are effectively no-op, but their existence enables additional use cases through overriding. This is such a case where lacking the passthrough it is quite difficult to achieve without patching nixpkgs, which is inconvenient and hinders experimentation and development.

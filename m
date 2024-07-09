From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate python packages from nose to pynose
Date: Tue, 09 Jul 2024 00:45:56 +0000
Message-ID: <311054.c2215837170@nixpkgs.nixlore.dev>
In-Reply-To: <311054@nixpkgs.nixlore.dev>
References: <311054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311054#issuecomment-2215837170
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting implementation details!

In gentoo, there is a global repository directory containing license terms and conditions, and the file `profiles/license_groups` maps many registered license to some meta-group such as (random sampling):
- `@FREE`
- `@GPL-COMPATIBLE`
- `@FSF-APPROVED`
- `@OSI-APPROVED-FREE`
- `@MISC-FREE`
- `@BINARY-REDISTRIBUTABLE`
- `@EULA`

Users would have to specify which licenses they accept to use (the default is `ACCEPT_LICENSE="-* @FREE"`). Most people probably do not add `ACCEPT_LICENSE="JetBrains-business"` or some such, so the result is if you try to install certain packages...

```
!!! All ebuilds that could satisfy "goland" have been masked.
!!! One of the following masked packages is required to complete your request:
- dev-util/goland-2022.3.3-r1::gentoo (masked by: || ( JetBrains-business JetBrains-classroom JetBrains-educational JetBrains-individual ) license(s), ~amd64 keyword)
A copy of the 'JetBrains-business' license is located at '/var/db/repos/gentoo/licenses/JetBrains-business'.

A copy of the 'JetBrains-classroom' license is located at '/var/db/repos/gentoo/licenses/JetBrains-classroom'.

A copy of the 'JetBrains-educational' license is located at '/var/db/repos/gentoo/licenses/JetBrains-educational'.

A copy of the 'JetBrains-individual' license is located at '/var/db/repos/gentoo/licenses/JetBrains-individual'.


For more information, see the MASKED PACKAGES section in the emerge
man page or refer to the Gentoo Handbook.
```

Project policy is to "ask the opinion of others before committing a new license, if you're not sure about the license". This is somewhat flexible obviously. The addition of new licenses is, incidentally, easy to coordinate and watch for changes. :D Getting the license wrong is a very human mistake, adding something that isn't a license at all would probably raise a few eyebrows.

There's no real room to mark a package as nonfree without stating the specific reason it isn't free, since "unknown" licenses are banned by CI-enforced policy.

The license groups in particular are very neat. It encourages accurate specification of "terms and conditions" independent of "is this license one that I consider free", since you can have arbitrarily grouped or recursively-grouped license sets to describe policy with, instead.

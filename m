From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: js8call: hamlib issues
Date: Mon, 06 Nov 2023 03:00:54 +0000
Message-ID: <265747.c1794011464@nixpkgs.nixlore.dev>
In-Reply-To: <265747@nixpkgs.nixlore.dev>
References: <265747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265747#issuecomment-1794011464
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So doing a little hacking, swapping to use hamlib_4 in the libs/buildInputs the build fails but not for hamlib releated issues.
The build failed on a qt related item. Added a patch to fix that:

![image](https://github.com/NixOS/nixpkgs/assets/11077277/a495c1a6-c09b-4606-ae82-0aaa764ab875)

Then ran into a "hamlib" related issue but only because the cmake.patch had defined to use hamlib3 caused errors for multiple definitions from this file.
https://bitbucket.org/widefido/js8call/src/24677a00343c2f3cc53f6762466a4b11893094f8/HamlibTransceiver.hpp#lines-21

So I removed the definition from the patch:
`add_definitions (-DJS8_USE_HAMLIB_THREE)`

Updating that patch with those changes seems to build... something. Haven't had a chance to test it on my ham radio pc only a VM that fails with more QT issues which I hope are just because it's a virtualbox vm.

I think we can probably use hamlib_4 with the right patches to fix the issues from the qt libs and remove the definition that tries to build against hamlib 3.

![image](https://github.com/NixOS/nixpkgs/assets/11077277/dd16f396-1835-43f5-9454-06b5ff18291a)

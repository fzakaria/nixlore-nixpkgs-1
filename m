From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Thu, 29 Aug 2024 05:38:39 +0000
Message-ID: <329450.c2316754644@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2316754644
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The default SHOULD be open after this driver release, but I'm not sure we can do anything for older devices besides adding a release note that older devices should explicitly disable the open kernel modules.
> 
> NO IT SHOULD NOT. At least not in the way you did. Sneakingly breaking things for users is something you should never do. You can't ever ever rely on people to read any type of documentation, like release notes, especially for people on unstable branch, which is like half of the people. Unless you throw that documentation in the face of said user, only then, MAYBE, user will read it.
> 
> My suggestion: This should be a mandatory option that user must choose. Option type should be set to be bool or null, it will be set to null for drivers >560, assert will guard against null value, will print a helpful error message that says that it must be set to true or false, and recommends for which cards one should set it to true or false.

Currently, there seems to be no assertion prompting you that you need to manually set whether to use the open driver. It will fail with  ```The option `hardware.nvidia.open' is used but not defined```

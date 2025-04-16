From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 16 Apr 2025 00:05:33 +0000
Message-ID: <394028.c2807814069@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2807814069
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear that you are underestimating the complexity of a change like this.

> This way users won't need to rely on home manager or other helpers to configure just a simple browser

Please take a look at the scope of the home-manager module at https://github.com/nix-community/home-manager/blob/master/modules/programs/chromium.nix. It has various options that operate inside the user's local `~/.config/chromium` directory, the NixOS module should never interact with that.

For changing the command like arguments (`chromium.override { commandLineArgs = []; }`) and various other customizations it is furthermore necessary to modify the package used.

Some other customizations are however *only* available through a policy contained in `/etc`, as such not in scope of the home-manager module either.

Enforcing a package to be set in the NixOS module for policies to work **breaks** these setups. It needs to be possible to set policies without putting a package in the system closure. Users shouldn't need to do tricks to not have a chromium package in their system and possible another, customized chromium package in their home closure.

For more issues and edge cases changes to this module uncover please refer to #334726

> I think we can add release notes entry to show the breaking changes or something similar

A release entry is good to convey changes, however users should be informed about breaking changes affecting their configuration at evaluation time. Assertions and warnings are the right tool to change the behavior of options here.

> Your change made zero sense and should have never been merged.

You are referring a pull requesting *reverting* changes to the module that caused breakage. Please don't label changes as not making sense that easily.

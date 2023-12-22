From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-provided systemd hardening options are prone to cause problems for downstream users
Date: Fri, 22 Dec 2023 19:17:05 +0000
Message-ID: <270637.c1868005232@nixpkgs.nixlore.dev>
In-Reply-To: <270637@nixpkgs.nixlore.dev>
References: <270637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270637#issuecomment-1868005232
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `lib.mkOptionDefault` wouldn't really make sense, since you would still be required to find the default values of all the options, and set them to that.

I think some version of what @pbsds purposes makes much more sense, and could be added to a services that wish to harden easily.
Then there could also be some standard profiles for systemd hardening that could be used in combination with this.
Ie. `services.myservice.enableHardening` could be used, combined with default profiles `systemd.services.<name>,hardening.light = true;`, or something.

My current issue is with services such as transmission, where _a lot_ of options are set, and unsetting all these options, it's actually easier to fork nixpkgs/fork the module, remove it all, instead of finding _all_ the default values for all the systemd settings.

I don't agree with what was done in : https://github.com/NixOS/nixpkgs/pull/259217 , as it doesn't provide the user with _any_ information on why it was done, or what setting those options to false (in this case), would change/allow it to work with (without finding the issue/PR anyways).

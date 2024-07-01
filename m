From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Mon, 01 Jul 2024 20:10:35 +0000
Message-ID: <323866.c2200941215@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#issuecomment-2200941215
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second note, this is a pretty breaking change since we now do not allow use of `${vcpkg-tool}/bin/vcpkg` with the 5 flags we are setting (I know I at least have used this as an escape hatch in the past, to avoid the overrides in `${vcpkg}/bin/vcpkg`). I think we should write a release note, and maybe document the use of these 5 variables somewhere.

I'm also open to do some kind of magic, where we detect the incoming flags from outside the wrappeer and drop the overrides accordingly. I think it would make for a more native-feeling, seamless experience. But I'm not very confident in my bash skills :sweat_smile: 

I'll mark the PR as draft in the meantime.

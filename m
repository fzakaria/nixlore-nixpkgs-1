From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 19:10:49 +0000
Message-ID: <369421.c2565828794@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2565828794
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's very likely that I misunderstood the diff. I thought the optional `newScope` attribute defaulted to a `throw`, making it effectively mandatory and forcing every usage of `packagesFromDirectoryRecursive` to define a scope.

Ah, no, not at all.  Some arguments default to `throw` to make them optional while still rejecting unknown arguments (bf5cd41edb033709ac14f9c45f04ff2070ccc542)
I could have used `null` I guess, but it seemed clearer to use a `throw` when using the default value *at all* is a bug (in `packagesFromDirectoryRecursive`'s implementation)

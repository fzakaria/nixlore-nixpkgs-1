From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ftjam,jam}: migrate to by-name
Date: Mon, 23 Sep 2024 21:14:59 +0000
Message-ID: <343849.c2369402946@nixpkgs.nixlore.dev>
In-Reply-To: <343849@nixpkgs.nixlore.dev>
References: <343849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343849#issuecomment-2369402946
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A general question: these used to have more unified build rules since both packages are fairly similar (`mkJam` in the old tree). Is there no good way to do that with the new by-name packages?

I don't think it will be easy. 
Best I can think about is by creating `mkJam` as a helper, similar to (say) `buildGoPackage`. But it would be too strange to create a "general-purpose" function to build only two pieces of software.

Another possibility would be writing `ftJam` as `jam.overrideAttrs`. Too ugly to be useful.

Further, albeit being very similar, the differences between jam and ftjam are big enough to treat them as separate packages.

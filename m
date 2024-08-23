From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Fri, 23 Aug 2024 21:31:26 +0000
Message-ID: <334243.c2307836776@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2307836776
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that’s a fine approach. If the only reason is to support older platforms, and it’s not even maintained upstream anymore, then I’d make the minimum 11.0 to match the maintained upstream. Otherwise, the way to go is to build one kext package and one DriverKit (or make it a flag). Producing different outputs depending on the build machine is very impure. (Ideally, `sw_vers` would lie and report the version associated with the SDK regardless of the builder.)

From: "l-monninger" <l-monninger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include_bytes` does not work as expected with`buildRustPackage` for git dependencies
Date: Fri, 07 Jun 2024 14:08:36 +0000
Message-ID: <312122.c2154925783@nixpkgs.nixlore.dev>
In-Reply-To: <312122@nixpkgs.nixlore.dev>
References: <312122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312122#issuecomment-2154925783
X-GitHub-Login: l-monninger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's the error! Thanks for taking a closer look! 

We had hypothesized that this was because of a source filter being applied to vendored dependencies. I believe @andyjsbell had actually found the particular spot in Crane where that appeared to occur. But, if this is down to Cargo Vendor behavior, that would make sense and prevent us running that fools errand. 

I'm going to leave open until I have time to confirm.

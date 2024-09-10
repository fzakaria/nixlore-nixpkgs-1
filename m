From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Tue, 10 Sep 2024 07:27:24 +0000
Message-ID: <340633.c2339878348@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2339878348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, that would make sense, except wasn't the point of #8299 to disable Steam's runtime and use native dependencies? Am I misunderstanding? Was that never the intention? Or was that how Steam was handled in the past, but isn't any more? That pr is almost a decade old; I wouldn't be surprised.

NixOS cannot possible provide the binaries in old versions of the runtime. Also we then don't need to debug ABI incompatiblies or need to worry about the exact versions of the libraries. The runtime is downloaded anyway and saves us a bunch of maintenance and debugging and more things hopefully just work and the steam package becomes smaller and easier to maintain.

> And the same probably applies to curl with gnutls (#340710), though performance may have been a reason for switching (unfortunately the reason wasn't left in the code or commit message; I'll take this as a lesson to be much more generous with comments/explanations of reasoning for code changes).

That probably just matched what steam was using at the time. IIRC curl is used to upload crash reports. Does performance matter there? Probably not. 

Comments need to be on point and as long as necessary but as short as privilege. No one likes to read really long comments that have no information.

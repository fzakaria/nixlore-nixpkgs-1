From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wsjtx, js8call: unvendor hamlib
Date: Thu, 09 Nov 2023 04:02:22 +0000
Message-ID: <265897.c1803127868@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897#issuecomment-1803127868
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw the wsjtx PR, will follow up with testing on that tomorrow.

I did some more poking around following the thread in the wsjtx-devel group. They linked the fedora spec for how they were building with latest hamlib which led me to look at how they're doing js8call. 

A few patches, env vars and cmake flags to remove the static lib requirement and we should be able to js8call build work with latest hamlib 4.5.x. They've been on 4.x for a while...

https://src.fedoraproject.org/rpms/js8call/tree/rawhide

I also took a peak at the debian rpm and found their ci/cd for js8call which was ugly and filled with failed builds so quickly ran away from there. Wouldn't not recommend, they also have that weird wsjtx-data dependency that always caused me problems and ultimately led me to Nix so.... Fedora!

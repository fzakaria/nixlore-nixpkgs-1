From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: fix build if pythonSupport is enabled
Date: Fri, 17 Jan 2025 13:14:29 +0000
Message-ID: <372655.c2598344341@nixpkgs.nixlore.dev>
In-Reply-To: <372655@nixpkgs.nixlore.dev>
References: <372655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372655#issuecomment-2598344341
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27, yes I agree.

It is broken now and the fix is ready with no changes to the API. Splitting plpython3u into a separate package is a breaking change, that will take some extra time, caution and requires changes on the user side. It is also not related to the fix, but a new feature.

I will also try to look into it, but it is the same for me – no guarantees. I hoped to find some time today, but the world has different plan for me…

Not sure if plpython3u can be built on its own or if it requires to build the whole of postgres to just extract the module in the end. Then we would not have gained anything, it would actually be worse. Other distros do have it packaged separately, but since they are binary distributions (e.g. debian) they don’t have the problem of long build times on user machines. Gentoo for example does not package it separately. However, I haven’t look at the build scripts yet, so this is just some uninformed rumbling at this point.

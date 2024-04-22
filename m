From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix build if clang
Date: Mon, 22 Apr 2024 13:01:26 +0000
Message-ID: <305821.c2069350308@nixpkgs.nixlore.dev>
In-Reply-To: <305821@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821#issuecomment-2069350308
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just opened a couple of PRs that fix similar issues to this one. #305874 #305875 #305877. The problem is this is probably quite widespread among older packages. So do we want to make `-std=c89` the preferred solution or a patch to be submitted to upstream? For many of these packages upstream has long since become unresponsive as well.

The approach I generally followed with https://github.com/NixOS/nixpkgs/issues/234710 was to fix the broken code when possible. If there is an active upstream, I checked for a solution there first. If there was but no fix, I submitted a patch upstream and referenced that in my PRs to nixpkgs. Otherwise, I vendored the patches. I only fell back to suppressing errors with compile flags as a last resort.

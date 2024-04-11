From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 07:27:27 +0000
Message-ID: <303193.c2049088835@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2049088835
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't quite clear: with `fetchpatch` you could do `excludes = [ "ADVISORIES" ];` which is probably what we want because then, applying the patch won't fail. I fully agree that we don't want to _fetch_ the patch though, but keep it in our repo given how we generate it. I don't know the exact implementation off the top of my head, so we'll probably won't be able to reuse the function itself though.

> Maybe the best approach will be to simply split the commit? First remove the old stuff and only after that add the new one? That way I don't think the two would ever exist at once.

Yeah, if my suggestion isn't trivially doable, that's a reasonable approach as well.
Though I _think_ it might further complicate updating the patchset.

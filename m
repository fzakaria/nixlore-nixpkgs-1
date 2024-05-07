From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ytmdesktop
Date: Tue, 07 May 2024 14:03:52 +0000
Message-ID: <298748.c2098488705@nixpkgs.nixlore.dev>
In-Reply-To: <298748@nixpkgs.nixlore.dev>
References: <298748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298748#issuecomment-2098488705
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I was the package maintainer, before it was deleted, but I personally haven't used ytmdesktop for quite some time now, because v1 had some known issues on my setup. I would like to switch back to it with v2 being out, tho) 

I think we could revert the commit, but it probably makes more sense to just create a new package with the v2 version. Also, if we do re-add v1, we probably need to mark it as insecure as it has some EOL dependencies iirc.

I tried packaging v2 some time ago, but didn't get anywhere due to my lack of js/electron experience. The workaround I used for v1, just re-packaging the appimage, is no longer possible, as you stop releasing appimages. If there is an appimage release of v2, I could probably create a simple v2 package and then also maintain that. Though, I don't know how much effort maintaining an additional release format upstream is for you. Sadly, I currently don't have the time to figure out how to package ytmdesktop from source, but maybe someone else is willing and able to do that.

Adding (mostly) automatic updates, once we have a working v2 packages, shouldn't be hard with [nixpkgs-update](https://nix-community.github.io/nixpkgs-update/#introduction) and the related infrastructure in nixpkgs. (Though, I personally have no experience with that yet.)

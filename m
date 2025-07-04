From: "Technetium1" <Technetium1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Fri, 04 Jul 2025 22:09:50 +0000
Message-ID: <418473.c3037308242@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3037308242
X-GitHub-Login: Technetium1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some user who had the problem previously now doesn't have it anymore (albeit through chaotic-aur, but I don't think they make any changes to the packages that they build)

We were testing, and there were changes. LTO seems to be the most likely culprit, as it's working again after disabling it, at least as reported so far. You can see the changes from AUR [here](https://gitlab.com/chaotic-aur/pkgbuilds/-/commits/main/floorp?ref_type=heads). Any other modifications for other packages are within `.CI/`. In this case [`prepare`](https://gitlab.com/chaotic-aur/pkgbuilds/-/commit/e28dfd37e773a778a78be734e083b98818031ef5#7d9a9d619fea7cec4f199dd44db18a97f5fde615) contained:
> `sed -e '/ac_add_options --enable-lto/d' -i PKGBUILD`

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 29 Dec 2024 16:09:27 +0000
Message-ID: <355847.c2564769793@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2564769793
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like GitHub is caching some variables (like branch info), even in subsequent re runs.

Should be fixed by a (force) push.

We can also configure the yml to run on edited events, (which includes base branch change event, pr body updated), like https://github.com/NixOS/nixpkgs/blob/adaa9f280329b5f814e8dc83eceddd42b20f72f4/.github/workflows/nixpkgs-vet.yml#L14C1-L14C51

Wish there was just a `base_changed` event though, but that's upto GitHub https://github.com/orgs/community/discussions/35058

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR+SteamVR broken on latest unstable
Date: Wed, 30 Oct 2024 16:22:51 +0000
Message-ID: <352304.c2447708058@nixpkgs.nixlore.dev>
In-Reply-To: <352304@nixpkgs.nixlore.dev>
References: <352304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352304#issuecomment-2447708058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fb4afaa052082fe0d9f5a325047deb429e782bdf is a commit on master, not staging-next. Though staging-next did contain it because master is periodically merged into it, it's not relevant here. As far as this bug is concerned, fb4afaa052082fe0d9f5a325047deb429e782bdf should behave the same as the branch-off point of that staging cycle which is the merge of the last staging-next (fb4afaa052082fe0d9f5a325047deb429e782bdf).

Could you please verify that assertion and then do a quick first-parent bisect between 28e9b6d60ffd048dbbfbce525f8ab5bd726a22c3 (good) and 273673e839189c26130d48993d849a84199523e6 (bad)?

If it lands you on that cycle's staging merge (3cafcf5ed6b60f944303b63ad93ee6f62362610a), you need to bite the bullet and bisect from that staging merge's second parent as the bad commit in order to find the cause. At that point I'd advise you to debug this because bisecting staging is anything but fun with such a huge closure even on a fast machine.

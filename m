From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_micromamba_1.5.8_=E2=86=92_2.0.5?=
Date: Sat, 15 Feb 2025 11:44:02 +0000
Message-ID: <381974.c2660884981@nixpkgs.nixlore.dev>
In-Reply-To: <381974@nixpkgs.nixlore.dev>
References: <381974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381974#issuecomment-2660884981
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, a couple of things

Firstly I don't use micromamba any more (I've switched to devenv + poetry, maybe later uv when time allows), so I'm unlikely to put much time into this. I can maybe help with some testing or guidance.

I noticed that micromamba is apparently just the static build of mamba? I can't remember if this was also the case before 2.0 but anyway it doesn't make much sense to build micromamba I don't think. I was able to build mamba 2.0.5 but for some reason it doesn't like being linked / renamed to `micromamba`. I'm probably doing something stupid. I guess for compatibility there should be a trivial micromamba package that's just a wrapper over mamba.

Speaking of wrappers I noticed that there's a `libmamba` package that's pretty much a duplicate of this. A mamba package should just be a thin wrapper over libmamba using overrideAttrs to amend some minor details.

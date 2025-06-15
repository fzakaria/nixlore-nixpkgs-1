From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decent-sampler: cannot launch in REAPER due to missing library libnghttp2
Date: Sun, 15 Jun 2025 11:58:54 +0000
Message-ID: <416829.c2973718724@nixpkgs.nixlore.dev>
In-Reply-To: <416829@nixpkgs.nixlore.dev>
References: <416829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416829#issuecomment-2973718724
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if maybe there's a way to reasonably fix this at the package level, i.e. statically link libnghttp2 when building (probably not; this is closed source software AFAIK), to avoid having to add this library to all VST host software to allow it to load decent-sampler.

Thanks for that very detailed bug report. As you say Decent Sampler is closed source, so the logical option seems to be to add `libnghttp2` as an input to all the packages people want to load the Decent Sampler plugin (in this case REAPER). There may be a more meta way of handling this, but I can't see it. The PR's are pretty trivial to make, so I suggest people put in a PR (to the program loading the plugin) rather than a bug report. Open to any contrary suggestions, but I can't see any better way.

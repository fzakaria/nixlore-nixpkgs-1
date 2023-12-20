From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Wed, 20 Dec 2023 23:49:20 +0000
Message-ID: <275544.c1865285913@nixpkgs.nixlore.dev>
In-Reply-To: <275544@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#issuecomment-1865285913
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up. I wasn't aware of that PR. Yeah, we should get that merged first. It's a shame though that the package init also targets staging since strictly speaking only the ffmpeg change would require that.

I haven't had Intel hardware for a while so I can't really say if temporarily disabling the QuickSync OBS plugin (obs-qsv11) via `-DENABLE_QSV11=OFF` would work for most users. Then we could drop the dependency on `libvpl` for now. My guess would be that encoding on Intel hardware via VAAPI would still be available in OBS in that case but I can't test.

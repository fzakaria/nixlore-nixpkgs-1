From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Wed, 10 Jul 2024 03:08:59 +0000
Message-ID: <323397.c2219457222@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#issuecomment-2219457222
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing 4k/HD content, I found Plex wasn't using my integrated intel GPU. Thanks to NixGL, I was able to narrow down the problem to the version of `libglvdn`. It needs this library to work properly, but the newest version in unstable isn't compatible with the libraries that ship in the snap distribution. Pinning this to a previous version seems to have done the trick. This also solved the stability issues I was experiencing on system no. 3 so hopefully everything is a little more stable.

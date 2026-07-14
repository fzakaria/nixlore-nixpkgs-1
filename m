From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Tue, 14 Jul 2026 07:43:19 +0000
Message-ID: <356387.c4966583414@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-4966583414
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into if we can drop `pcre-cpp`, it seems this can not be built anymore from pcre2. A grep shows it is still used in 2 packages `pkgs/by-name/ei/eiskaltdcpp/package.nix` and `pkgs/applications/video/kodi/unwrapped.nix`.

I created a PR for eiskaltdcpp: https://github.com/NixOS/nixpkgs/pull/533981 and it seems the next codi release [will support pcre2](https://github.com/xbmc/xbmc/blob/master/CMakeLists.txt#L260) while the[ current on does not](https://github.com/xbmc/xbmc/blob/a3a448d26b8d560a65655dab2cd122994dc4e146/CMakeLists.txt#L218C19-L218C23). And i assume there will be a new kodi release at some point since they are already at [Beta 1](https://kodi.tv/article/kodi-22-piers-beta-1/).

After these 2 updates i think `pcre-cpp` can be dropped.

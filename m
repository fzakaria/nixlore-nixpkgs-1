From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix path used by run0
Date: Sun, 22 Sep 2024 18:05:25 +0000
Message-ID: <343556.c2366897878@nixpkgs.nixlore.dev>
In-Reply-To: <343556@nixpkgs.nixlore.dev>
References: <343556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343556#issuecomment-2366897878
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. While this "works", I was also hesitant about the impurity (hence the draft PR).

Are you saying that this is the correct behavior, and we shouldn't make a change? I can understand the point of view but it does bother me that I wouldn't be able to use `run0` quite as simply as on another distro (`run0 --setenv PATH` is slightly annoying to type).

Is the issue with hardcoding `git` in `nixos-rebuild` the increased closure size? In that case perhaps a parameter to the derivation to enable it would work.

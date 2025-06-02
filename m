From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: don't force graphical-session.target activation for UWSM sessions
Date: Mon, 02 Jun 2025 08:21:19 +0000
Message-ID: <391801.c2929386257@nixpkgs.nixlore.dev>
In-Reply-To: <391801@nixpkgs.nixlore.dev>
References: <391801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391801#issuecomment-2929386257
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

niri should be excluded as well. When niri is started using the recommended `niri-session` script[^1] (the default when starting from a display/login manager), `niri.service`[^2] is started[^3], which starts `graphical-session.target`[^4].

[^1]: https://github.com/YaLTeR/niri/blob/1911cf3f55ac3d9d24c8692434a93214dcbde9ba/resources/niri-session
[^2]: https://github.com/YaLTeR/niri/blob/1911cf3f55ac3d9d24c8692434a93214dcbde9ba/resources/niri-session#L37
[^3]: https://github.com/YaLTeR/niri/blob/1911cf3f55ac3d9d24c8692434a93214dcbde9ba/resources/niri.service
[^4]: https://github.com/YaLTeR/niri/blob/1911cf3f55ac3d9d24c8692434a93214dcbde9ba/resources/niri.service#L3

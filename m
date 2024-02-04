From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: remove leading slash from paths
Date: Sun, 04 Feb 2024 11:32:48 +0000
Message-ID: <284508.c1925716345@nixpkgs.nixlore.dev>
In-Reply-To: <284508@nixpkgs.nixlore.dev>
References: <284508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284508#issuecomment-1925716345
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more proper fix would probably be to disallow leading slashes via an assertion or similar, because the approach here still leaves the collision problem open ("what if both `etc."resolv.conf"` and `etc."/resolv.conf"` are defined?").

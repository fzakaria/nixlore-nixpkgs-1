From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Fri, 17 Jan 2025 20:46:25 +0000
Message-ID: <373494.c2599161189@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2599161189
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered it wouldn't build on any platform and traced it down to the incorrect `stdenvNoCC.isDarwin`/`stdenvNoCC.isDarwin`. We need to get either the `hostPlatform` or the `buildPlatform` from stdenv before asking what it is. (My bad -- I suggested the short form to you.)

Importing `buildPlatform` from `stdenvNoCC` makes the rest of the code tidier.

Also fixed a couple of stylistic nits.

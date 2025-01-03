From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 17:19:23 +0000
Message-ID: <370353.c2569566792@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2569566792
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's reasonable to expect that fonts can be trusted. We also trust PATH and LD_LIBRARY_PATH to not contain malicious code.

Remember that I am not necessary talking about `freetype` here but `zlib` that upstream shipped with a 7 year old version [until recently](https://github.com/wez/wezterm/commit/8d3cd83fcd9194cbf1ecf0bf3fa0c2ddb4ea190b): https://github.com/madler/zlib/releases/tag/v1.2.11. And the main point is that it is difficult to pinpoint if the usage of `zlib` is safe inside the program (also it is difficult to pinpoint if the usage of `freetype` here is safe or not).

This is why my suggestion to switch to unstable builds for wezterm, now that upstream upgraded all bundled libraries (it is still using harfbuzz 9.0.0, but AFAIK no known issues here).

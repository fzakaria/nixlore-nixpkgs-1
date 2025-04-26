From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Sat, 26 Apr 2025 18:25:02 +0000
Message-ID: <401554.c2832508365@nixpkgs.nixlore.dev>
In-Reply-To: <401554@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#issuecomment-2832508365
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean libnvidia-ml.so.1? That's a library that should be included with nvidia drivers, mangohud doesn't compile it.

I don't think the nouveau drivers would use that though, so it's strange that manghud is trying to hook into the proprietary drivers. Maybe mangohud is hitting an edge case where it tries to fallback to the proprietary drivers if it can't connect to nouveau?

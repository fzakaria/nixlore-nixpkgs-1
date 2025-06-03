From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] yt-dlp: fix impersonation with curl-cffi
Date: Tue, 03 Jun 2025 18:12:32 +0000
Message-ID: <413385.c2936581012@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385#issuecomment-2936581012
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: The curl-impersonate package is very complex and difficult to maintain, and has gone through major breaking changes since v.1.0.0 (#369972). Nevertheless, yt-dlp only works correctly with the latest version of both curl-cffi and curl-impersonate.

There are binary builds of curl-cffi without the curl-impersonate dependency, which is what I'm proposing to use here. This is what I'm currently using because it fixes yt-dlp for me, but I'm also willing to help to find a less hacky solution.

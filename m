From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: fix build
Date: Fri, 20 Jun 2025 22:46:14 +0000
Message-ID: <418546.c2993062784@nixpkgs.nixlore.dev>
In-Reply-To: <418546@nixpkgs.nixlore.dev>
References: <418546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418546#issuecomment-2993062784
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were some breaking changes in https://discourse.gnome.org/t/libxml2-2-14-0-released/28025, including an soname bump (`libxml2.so.2` -> `libxml2.so.16`), which is the source of the original error

Using the latest and nixpkgs-build `libxml2` will result in other errors (like *no version information available* in `citrix-workspace` and a segfault in the end), the newer version is incompatible. Using the prebuild binary is probably the best until upstream bumps `libxml2`

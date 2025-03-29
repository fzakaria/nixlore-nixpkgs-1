From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.23.17 -> 0.24.2
Date: Sat, 29 Mar 2025 15:26:14 +0000
Message-ID: <394342.rc2019830169@nixpkgs.nixlore.dev>
In-Reply-To: <394342@nixpkgs.nixlore.dev>
References: <394342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394342#discussion_r2019830169
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/Revert-lib-yajl-drop-yajl-prefix-from-include-paths.patch b/pkgs/servers/mpd/Revert-lib-yajl-drop-yajl-prefix-from-include-paths.patch
> @@ -0,0 +1,88 @@
> [...]
> ++#define YAJL_CALLBACKS_HXX
> +
> + #include "util/Cast.hxx"
> +
> + #include <string_view>
> +
> +-#include <yajl_parse.h>
> ++#include <yajl/yajl_parse.h>

I think we should be able to replace the patch with a `substituteInPlace` here. That way we can reduce the diff as it's really just a single line change for each file

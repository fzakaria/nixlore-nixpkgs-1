From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] davinci-resolve: 18.6.6 -> 19.0
Date: Fri, 23 Aug 2024 16:19:19 +0000
Message-ID: <336610.rc1729218005@nixpkgs.nixlore.dev>
In-Reply-To: <336610.rc1728854602@nixpkgs.nixlore.dev>
References: <336610@nixpkgs.nixlore.dev> <336610.rc1728854602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336610#discussion_r1729218005
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -94,7 +94,7 @@ let
>          } ''
>          DOWNLOADID=$(
>            curl --silent --compressed "$DOWNLOADSURL" \
> -            | jq --raw-output '.downloads[] | select(.name | test("^'"$PRODUCT $VERSION"'( Update)?$")) | .urls.Linux[0].downloadId'
> +            | jq --raw-output '.downloads[] | .urls.Linux?[]? | select(.downloadTitle | test("^'"$PRODUCT $VERSION"'( Update)?$")) | .downloadId'

I'm not able to find a `releaseTitleName` in the JSON payload (https://www.blackmagicdesign.com/api/support/us/downloads.json). Probably going to keep it as `downloadTitle` unless I am missing where that one is located.

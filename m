From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] davinci-resolve: 18.6.6 -> 19.0
Date: Fri, 23 Aug 2024 11:57:11 +0000
Message-ID: <336610.rc1728854602@nixpkgs.nixlore.dev>
In-Reply-To: <336610.patch.dc9a240a0c49@nixpkgs.nixlore.dev>
References: <336610@nixpkgs.nixlore.dev> <336610.patch.dc9a240a0c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336610#discussion_r1728854602
X-GitHub-Login: amarshall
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

`releaseTitleName` also seems reasonable :8ball: . Either way agree this should be aligned with the updateScript.

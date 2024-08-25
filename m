From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] davinci-resolve: 18.6.6 -> 19.0
Date: Sun, 25 Aug 2024 05:09:43 +0000
Message-ID: <336610.rc1730211882@nixpkgs.nixlore.dev>
In-Reply-To: <336610.rc1728854602@nixpkgs.nixlore.dev>
References: <336610@nixpkgs.nixlore.dev> <336610.rc1728854602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336610#discussion_r1730211882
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

Sorry meant `releaseNotesTitle`, but again no strong feelings here, and I think whichever is picked the fetch and updateScript should use the same field to minimize confusion and delta.

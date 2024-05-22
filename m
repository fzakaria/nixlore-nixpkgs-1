From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mattermost:_9.5.4_=E2=86=92_9.5.5?=
Date: Wed, 22 May 2024 17:21:09 +0000
Message-ID: <312507.rc1610377525@nixpkgs.nixlore.dev>
In-Reply-To: <312507.rc1605470436@nixpkgs.nixlore.dev>
References: <312507@nixpkgs.nixlore.dev> <312507.rc1605470436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312507#discussion_r1610377525
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -34,7 +34,7 @@ buildGoModule rec {
>  
>    webapp = fetchurl {
>      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
> -    hash = "sha256-OVq+puaXPJGOmW9pcgX24LXBfYLzuczRY7KG2tQBY3Q=";
> +    hash = "sha256-tgds8eTBeisuJcLgtx6zOiFUcVL1oU0LLbPqmh4SQUU=";
>    };
>  
>    vendorHash = "sha256-TJCtgNf56A1U0EbV5gXjTro+YudVBRWiSZoBC3nJxnE=";

tbh i'm not sure it *could* work. Which is to say, it mysteriously fails every time rn, but even if it didn't does it more than `nix-update` would, which (having tried it) fails to update e.g. the frontend's hash?

So afaict even in the best case it would result in unfinished PRs with mistakes which are easy to miss during review.

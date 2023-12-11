From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.longestValidPathPrefix: init
Date: Mon, 11 Dec 2023 12:25:28 +0000
Message-ID: <273004.rc1422393635@nixpkgs.nixlore.dev>
In-Reply-To: <273004.rc1421838193@nixpkgs.nixlore.dev>
References: <273004@nixpkgs.nixlore.dev> <273004.rc1421838193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273004#discussion_r1422393635
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -80,6 +87,71 @@ rec {
> [...]
> +      => ["a"]
> +      attrsets.longestValidPathPrefix ["z" "z"] x
> +      => []
> +      attrsets.longestValidPathPrefix ["z" "z"] (throw "no need")
> +      => []
> +
> +    Type:
> +      attrsets.longestValidPathPrefix :: [String] -> Value -> [String]

In my use case, this optimization does not apply.
I'd prefer not to complicate the code until there's a use for the extra function.

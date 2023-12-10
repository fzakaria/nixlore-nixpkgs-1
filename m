From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.longestValidPathPrefix: init
Date: Sun, 10 Dec 2023 23:31:27 +0000
Message-ID: <273004.rc1421838193@nixpkgs.nixlore.dev>
In-Reply-To: <273004.patch.7d993b9521aa@nixpkgs.nixlore.dev>
References: <273004@nixpkgs.nixlore.dev> <273004.patch.7d993b9521aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273004#discussion_r1421838193
X-GitHub-Login: infinisil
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

Have you considered this variant?

```suggestion
      attrsets.longestValidPathPrefixLength :: [String] -> Value -> Int
```

This could allow avoiding the resulting list allocation if that's not necessary.

See also https://github.com/NixOS/nixpkgs/blob/0838486e9183ce39398f01b221766e68b50f405c/lib/fileset/internal.nix#L647-L653

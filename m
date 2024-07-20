From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 20:17:06 +0000
Message-ID: <327114.rc1685530065@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685530065
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +  */
> +  getFirstOutput =
> +    candidates: pkg:
> +    let
> +      outputs = builtins.filter (name: hasAttr name pkg) candidates;
> +      output = builtins.head outputs;
> +    in
> +    if pkg.outputSpecified or false then

`getOutput`, for some reason, does not use the `a.b or c` construct, I'd guess it was written for an older version of nix; the construct is used elsewhere in Nixpkgs extensively, so I think it's fine to introduce it here

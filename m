From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 20:15:22 +0000
Message-ID: <327114.rc1685529931@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685529931
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +    `pkg`
> +
> +    : 2\. Function argument
> +
> +    # Type
> +
> +    ```
> +    getFirstOutput :: [String] -> (Derivation | DerivationOutput) -> DerivationOutput

CC @emilazy I ended up changing all of the signatures to what I think they really are. The name `DerivationOutput` is somewhat arbitrary, maybe I should document that `DerivationOutput` is `Derivation` augmented with `{ outputName: String, outputSpecified: Bool }`, but I doubt this is the right place to communicate this

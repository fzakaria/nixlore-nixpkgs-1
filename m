From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: mark as broken
Date: Mon, 25 Mar 2024 15:19:27 +0000
Message-ID: <298862.rc1537774152@nixpkgs.nixlore.dev>
In-Reply-To: <298862.rc1537495990@nixpkgs.nixlore.dev>
References: <298862@nixpkgs.nixlore.dev> <298862.rc1537495990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298862#discussion_r1537774152
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/trezor-suite/default.nix b/pkgs/applications/blockchains/trezor-suite/default.nix
> @@ -53,6 +53,10 @@ appimageTools.wrapType2 rec {
>    '';
>  
>    meta = with lib; {
> +    # this application does not perform its core functionality.
> +    # ref: https://github.com/NixOS/nixpkgs/issues/281975
> +    broken = true;
> +

for context, i added this in order to provide a visual break between the comment lines and the `broken` attribute, and the rest of the `meta` attributes.  i've removed it in 2beb7de, but personally, i think the original formatting is more readable. let me know your thoughts.

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Fri, 12 Sep 2025 08:02:19 +0000
Message-ID: <407091.rc2343351174@nixpkgs.nixlore.dev>
In-Reply-To: <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev> <407091.patch.71c3187076c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#discussion_r2343351174
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfossil/nix-prefetch-fossil b/pkgs/build-support/fetchfossil/nix-prefetch-fossil
> @@ -0,0 +1,121 @@
> [...]
> +mkdir -p "$checkoutDir"
> +
> +# Open the repository at the specified revision
> +pushd "$checkoutDir" >/dev/null
> +fossil open "$tmpPath/fossil-clone.fossil" "$rev" >&2
> +
> +# Get the actual commit hash
> +actualRev=$(fossil info | grep ^checkout: | awk '{print $2}')

Could be `cut` removing another dependency inside the script. Additionally, the other prefectechers that do use `awk` add `gawk` as an input to have some certainty about which `awk` is being deployed (tho this usage is probably trivial/portable).

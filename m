From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 07:11:52 +0000
Message-ID: <326402.rc1675418856@nixpkgs.nixlore.dev>
In-Reply-To: <326402.rc1675361658@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev> <326402.rc1675361658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#discussion_r1675418856
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -35,6 +35,28 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://github.com/monero-project/monero/pull/9367
> +    (fetchpatch2 {
> +      url = "https://github.com/monero-project/monero/commit/d81da086ec5088a04b3f7b34831e72910300e2f7.patch?full_index=1";
> +      hash = "sha256-ZJGiDMk5DMmEXwzoUYPC+DIoebluFh54kMQtQU78ckI=";
> +      excludes = [ "external/miniupnp" ];
> +    })
> +
>      ./use-system-libraries.patch

The previous anti‐vendoring patch was actually not fully functional in terms of specifying the header locations. The upstream PRs that fix miniupnpc 2.2.8 also forced the vendoring even harder. So since it’ll need dealing with anyway on the next version, I just fixed the anti‐vendoring stuff and reduced its size in the process.

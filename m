From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.45.4 -> 1.46.1
Date: Thu, 27 Jun 2024 12:48:49 +0000
Message-ID: <321644.rc1657076746@nixpkgs.nixlore.dev>
In-Reply-To: <321644.rc1649531252@nixpkgs.nixlore.dev>
References: <321644@nixpkgs.nixlore.dev> <321644.rc1649531252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321644#discussion_r1657076746
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -60,18 +60,12 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals withSsl [ openssl ];
>  
>    patches = [
> +    # Allow ndsudo to use non-hardcoded `PATH`
> +    # See https://github.com/netdata/netdata/pull/17377#issuecomment-2183017868
> +    #     https://github.com/netdata/netdata/security/advisories/GHSA-pmhq-4cxq-wj93
> +    ./patches/ndsudo-fix-path.patch

Ah, that's a good idea, thanks! But I think it's out of the scope of this PR. 
I'll work on it in the upcoming PR.

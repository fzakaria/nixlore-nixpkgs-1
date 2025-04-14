From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Mon, 14 Apr 2025 20:12:26 +0000
Message-ID: <390476.rc2042862154@nixpkgs.nixlore.dev>
In-Reply-To: <390476.rc2042855613@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev> <390476.rc2042855613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#discussion_r2042862154
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -71,29 +72,27 @@ let
> [...]
> -      "WritableDataStoreTraits<ArrItem>::template set" \
> -      "WritableDataStoreTraits<ArrItem>::set"
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      name = "build-with-boost-187";
> +      url = "https://946495.bugs.gentoo.org/attachment.cgi?id=914594";
> +      hash = "sha256-FVCpfkOe8a7zRG7QXoBu6i8I4sFu2i/j+E9uKPGmcec=";

Just refetched, hash seems to be correct, unless gentoo bugtracker does something funny

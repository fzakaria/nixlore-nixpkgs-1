From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-20241027 -> 2024-final
Date: Sun, 30 Mar 2025 09:26:22 +0000
Message-ID: <390498.rc2020107847@nixpkgs.nixlore.dev>
In-Reply-To: <390498.rc2018224475@nixpkgs.nixlore.dev>
References: <390498@nixpkgs.nixlore.dev> <390498.rc2018224475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390498#discussion_r2020107847
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -44,12 +44,12 @@ let
>    version = {
>      # day of the snapshot being taken
>      year = "2024";

> When `final = true`, the year/month/day information is completely discarded (if not, that's a bug!).

Now, actually it doesn't! That `lib.optionals` should really be `if ... then ... else ...`!
https://github.com/NixOS/nixpkgs/blob/acc137d81e3a6d099af71eea0c8fbb436fb36d6c/pkgs/tools/typesetting/tex/texlive/default.nix#L60

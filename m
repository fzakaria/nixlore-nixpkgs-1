From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svox: 2018-02-14 -> 2021-05-06 + darwin fix
Date: Tue, 21 Jan 2025 10:03:48 +0000
Message-ID: <375450.rc1923419602@nixpkgs.nixlore.dev>
In-Reply-To: <375450.rc1923415111@nixpkgs.nixlore.dev>
References: <375450@nixpkgs.nixlore.dev> <375450.rc1923415111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375450#discussion_r1923419602
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
> @@ -2,22 +2,31 @@
> [...]
> +    rev = "21089d223e177ba3cb7e385db8613a093dff74b5";
> +    hash = "sha256-NmmYa3mVUSMsLC1blFAET3zLY66anGY2ff6ZQ424h1s=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "darwin-byte-order.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/ihuguet/picotts/pull/14.patch";

Ah, I didn't know that. So better to download the patch file and add it to the derivation?

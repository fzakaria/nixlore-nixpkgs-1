From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: 4.6.2 -> 4.6.3
Date: Sun, 02 Feb 2025 01:03:46 +0000
Message-ID: <378697.rc1938375565@nixpkgs.nixlore.dev>
In-Reply-To: <378697.patch.d98fdea0270f@nixpkgs.nixlore.dev>
References: <378697@nixpkgs.nixlore.dev> <378697.patch.d98fdea0270f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378697#discussion_r1938375565
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovftool/package.nix b/pkgs/by-name/ov/ovftool/package.nix
> @@ -1,62 +1,127 @@
> [...]
> +      curlOptsList = [
> +        "--json"
> +        requestJson
> +      ];
> +      downloadToTemp = true;
> +      nativeBuildInputs = [ jq ];
> +      postFetch = ''
> +        # Remove the specified curlOptsList from the curl opts.

I had no idea how to do this without IFD...

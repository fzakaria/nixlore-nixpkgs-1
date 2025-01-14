From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Tue, 14 Jan 2025 09:04:38 +0000
Message-ID: <355232.rc1914470658@nixpkgs.nixlore.dev>
In-Reply-To: <355232.rc1895973257@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.rc1895973257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1914470658
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binexport/package.nix b/pkgs/by-name/bi/binexport/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +        binexport.override { enableIDA = true; }
> +      ```
> +      Note that this would render the entire package unfree and non-redistributable
> +      due to the closed-source, proprietary nature of IDA and its SDK.
> +    '';
> +    homepage = "https://github.com/google/binexport";
> +    license = with lib.licenses; [ asl20 ];
> +    platforms = with lib.platforms; lib.intersectLists x86 (unix ++ windows);

Not entirely sure if this PR is hung up on anything else, but fwiw I think setting ida-sdk_8 to x86(-64)-only and only failing for it seems reasonable to me. Looking forward to this and eventual ghidra extension support making it's way in!

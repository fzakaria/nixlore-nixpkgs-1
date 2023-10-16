From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octorpki: init at 1.5.10
Date: Mon, 16 Oct 2023 12:49:13 +0000
Message-ID: <261385.rc1360617360@nixpkgs.nixlore.dev>
In-Reply-To: <261385.rc1360571469@nixpkgs.nixlore.dev>
References: <261385@nixpkgs.nixlore.dev> <261385.rc1360571469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261385#discussion_r1360617360
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octorpki/package.nix b/pkgs/by-name/oc/octorpki/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # arin.tal is special and need to be downloaded manually after agreeing to the terms.
> +  # Therefore it is not bundled with this.
> +  postInstall = ''
> +    cp -R cmd/octorpki/tals $out/tals
> +  '';
> +
> +  vendorSha256 = null;

Because they commit the vendored dependencies to git, so we don't need to download them.

See https://github.com/cloudflare/cfrpki/tree/master/vendor/github.com

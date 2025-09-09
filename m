From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 10:10:48 +0000
Message-ID: <416086.rc2332900864@nixpkgs.nixlore.dev>
In-Reply-To: <416086.patch.d24f103572bc@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.patch.d24f103572bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2332900864
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/network.sh b/lib/tests/network.sh
> @@ -114,4 +114,42 @@ expectFailure '(internal._ipv6.split "/::/").prefixLength'   "is not a valid IPv
> [...]
> +expectSuccess 'mkEUI64Suffix "001122aabbcc"'       '"211:22ff:feaa:bbcc"'
> +
> +expectSuccess 'mkEUI64Suffix "ff-ff-ff-ff-ff-ff"'  '"fdff:ffff:feff:ffff"'
> +expectSuccess 'mkEUI64Suffix "ffffffffffff"'       '"fdff:ffff:feff:ffff"'
> +expectSuccess 'mkEUI64Suffix "00.00.00.00.00.00"'  '"200:00ff:fe00:0000"'
> +expectSuccess 'mkEUI64Suffix "000000000000"'       '"200:00ff:fe00:0000"'
> +
> +expectFailure 'mkEUI64Suffix "123456789AB"'        "doesn't meet MAC address criteria"

Maybe one more testcase with an invalid hex character (`g` or higher) that is valid otherwise.
Maybe one more testcase with the mentioned mixed delimiters, that is valid otherwise.

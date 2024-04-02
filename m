From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 02 Apr 2024 18:42:21 +0000
Message-ID: <299409.rc1548390442@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1546695462@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1546695462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1548390442
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/tests.sh b/lib/network/tests.sh
> @@ -0,0 +1,129 @@
> [...]
> +expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1"' '"32"'
> +expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network.ipv4: Got a CIDR with no prefix length.'
> +expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/33"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, 33.'
> +expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/-1"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, -1.'
> +expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network.ipv4: Could not verify prefix length.'
> +
> +# Test prefix length to subnet mask conversion.
> +expectEqual 'internal.ipv4._prefixToSubnetMask "24"' '"255.255.255.0"'

Done and done!

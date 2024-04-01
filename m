From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 01 Apr 2024 18:35:02 +0000
Message-ID: <299409.rc1546695462@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.ff6f0e22d6d9@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.ff6f0e22d6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1546695462
X-GitHub-Login: roberth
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

You could still be a bit more adversarial in the tests perhaps. I haven't seen numbers larger than 255, or a missing component (e.g. `192.168.0` or 192.168.0.`)

From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 19:54:44 +0000
Message-ID: <318712.rc1644974142@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644974142
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/network.sh b/lib/tests/network.sh
> @@ -0,0 +1,84 @@
> [...]
> +expectFailure 'ipv6.fromString "::0:"'              "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString ":0::"'              "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString "0::0:"'             "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString "0:0:"'              "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString "0:0:0:0:0:0:0:0:0"' "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString "0:0:0:0:0:0:0:0:"'  "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString "::0:0:0:0:0:0:0:0"' "is incorrect IPv6 address"
> +expectFailure 'ipv6.fromString "0::0:0:0:0:0:0:0"'  "is incorrect IPv6 address"

this section should also be update with the `invalid` error message.

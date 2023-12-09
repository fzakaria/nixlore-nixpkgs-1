From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] betterbird: work around ICU-22132
Date: Sat, 09 Dec 2023 15:06:56 +0000
Message-ID: <272985.rc1421433229@nixpkgs.nixlore.dev>
In-Reply-To: <272985.patch.53e485c2ebe4@nixpkgs.nixlore.dev>
References: <272985@nixpkgs.nixlore.dev> <272985.patch.53e485c2ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272985#discussion_r1421433229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/betterbird/default.nix b/pkgs/applications/networking/mailreaders/betterbird/default.nix
> @@ -110,6 +112,22 @@ in ((buildMozillaMach {
> [...]
> +  # Betterbird is broken the same way Thunderbird is regarding VTZONE parsing in
> +  # [this issue][1] which is ultimately due to a [bug in Unicode ICU][2].
> +  # Therefore, Betterbird should apply the same patch that Thunderbird does at
> +  # present (see ../thunderbird/packages.nix, or [permalink][3]).
> +  #
> +  # [1]: https://bugzilla.mozilla.org/show_bug.cgi?id=1843007
> +  # [2]: https://unicode-org.atlassian.net/browse/ICU-22132
> +  # [3]: https://github.com/NixOS/nixpkgs/blob/2c7f3c0fb7c08a0814627611d9d7d45ab6d75335/pkgs/applications/networking/mailreaders/thunderbird/packages.nix#L82

And that line. It is the same git repo which shouldn't be to hard to find again.

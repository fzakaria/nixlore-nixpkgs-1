From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Tue, 14 Nov 2023 12:22:12 +0000
Message-ID: <266592.rc1392507322@nixpkgs.nixlore.dev>
In-Reply-To: <266592.r1729600450@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev> <266592.r1729600450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1392507322
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmo-rtl-sdr/package.nix b/pkgs/by-name/os/osmo-rtl-sdr/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cmakeFlags = lib.optionals stdenv.isLinux [
> +    "-DINSTALL_UDEV_RULES=ON"
> +    "-DWITH_RPC=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Software to turn the RTL2832U into a SDR receiver";

If possible, you could use the `longDescription` field to give a very brief description what the difference to the "main rtl-sdr package" is (2 or three lines).

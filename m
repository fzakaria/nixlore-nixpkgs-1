From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 11:56:55 +0000
Message-ID: <416086.rc2333262969@nixpkgs.nixlore.dev>
In-Reply-To: <416086.patch.d24f103572bc@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.patch.d24f103572bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2333262969
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -45,5 +53,49 @@ in
> [...]
> +      ```
> +      mkEUI64Suffix :: String -> String
> +      ```
> +
> +      # Argumemts
> +
> +      mac
> +      : The MAC address (may contain these delimiters: `:`, `-` or `.` but it's not necessary)

Is supporting multiple delimiters worth it? I think I've never seen a MAC address that's using something other than `:` for separator, that or without separator.

Using just `:` would simplify a bit the regex and the test cases.

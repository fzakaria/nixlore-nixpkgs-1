From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 13:55:30 +0000
Message-ID: <416086.rc2333740985@nixpkgs.nixlore.dev>
In-Reply-To: <416086.rc2333262969@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.rc2333262969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2333740985
X-GitHub-Login: nukdokplex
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

These 3 delimiters were chosen based on my personal experience. The `:` delimiter you know, it is used almost everywhere, the `-` delimiter used much less frequently, i know exactly you can see it in Windows' ipconfig utility. Well, i can't remember, but i really saw `.` delimiter somewhere, i swear xD.

Well, if we exclude `.`, there are still two delimiters, which are relatively frequently used, so i think we should support them anyway.

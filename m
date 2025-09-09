From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 13:58:11 +0000
Message-ID: <416086.rc2333749519@nixpkgs.nixlore.dev>
In-Reply-To: <416086.rc2332902461@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.rc2332902461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2333749519
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -45,5 +53,49 @@ in
> [...]
> +      mac
> +      : The MAC address (may contain these delimiters: `:`, `-` or `.` but it's not necessary)
> +    */
> +    mkEUI64Suffix =
> +      mac:
> +      pipe mac [
> +        # match mac address
> +        (match "^([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})$")

Very good idea for next pr, i would like to extract mac address parsing from here

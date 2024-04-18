From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 12:01:24 +0000
Message-ID: <279789.rc1570589904@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1570351499@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1570351499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570589904
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,96 @@
> [...]
> +    awk '{ gsub(/^.+]\(</, ""); gsub(/>).+/, ""); print }'
> +}
> +
> +check_repo() {
> +    test -d "$1" && test -f "$1/AnalogDisplay.md" && test -f "$1/DigitalDisplay.md"
> +}
> +
> +main() {

I prefer to have an explicit entry point in form of `main()` because:
- it's hard to follow scripts interweaving running code with function definitions
- it's a lot harder to locate where the code starts executing

I just apply this "policy" to anything larger than ~10 lines of bash, as soon as you reach it you need helper functions etc.

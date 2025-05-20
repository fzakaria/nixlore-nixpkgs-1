From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 16:43:28 +0000
Message-ID: <409110.rc2098439973@nixpkgs.nixlore.dev>
In-Reply-To: <409110.patch.29e390740cc6@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev> <409110.patch.29e390740cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#discussion_r2098439973
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -193,129 +123,53 @@
> [...]
> +    "https://download-mirror.savannah.gnu.org/releases/freetype/"
>    ];
>  
>    # SourceForge
>    sourceforge = [
> +    # TODO: What is the difference? Do we need both?
>      "https://downloads.sourceforge.net/"
>      "https://prdownloads.sourceforge.net/"

These seem to have the same IPs, so it's most likely the same:

https://www.nslookup.io/domains/downloads.sourceforge.net/dns-records/
https://www.nslookup.io/domains/prdownloads.sourceforge.net/dns-records/

```ShellSession
$ ping -c 1 -q prdownload.sourceforge.net | head -n1
PING prdownload.sourceforge.net (2606:4700::6812:c95) 56 data bytes

$ ping -c 1 -q download.sourceforge.net | head -n1
PING download.sourceforge.net (2606:4700::6812:c95) 56 data bytes
```

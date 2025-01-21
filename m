From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init-script-builder fix build
Date: Tue, 21 Jan 2025 13:23:09 +0000
Message-ID: <375160.rc1923723355@nixpkgs.nixlore.dev>
In-Reply-To: <375160.rc1921911659@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev> <375160.rc1921911659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160#discussion_r1923723355
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
> @@ -27,9 +27,6 @@ tmpOther="$targetOther.tmp"
> 
>  configurationCounter=0
> -numAlienEntries=`cat <<EOF | egrep '^[[:space:]]*title' | wc -l
> -@extraEntries@
> -EOF`

Ah, I see. It's inside of backticks, which are running `cat`, which is landing a heredoc, and the variable is never used.

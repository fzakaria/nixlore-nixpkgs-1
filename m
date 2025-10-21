From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: support x86_64-darwin
Date: Tue, 21 Oct 2025 14:37:55 +0000
Message-ID: <394695.rc2448602868@nixpkgs.nixlore.dev>
In-Reply-To: <394695.patch.58d95fea9981@nixpkgs.nixlore.dev>
References: <394695@nixpkgs.nixlore.dev> <394695.patch.58d95fea9981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394695#discussion_r2448602868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamcmd/steamcmd.sh b/pkgs/by-name/st/steamcmd/steamcmd.sh
> @@ -20,8 +20,7 @@ fi
>  if [ ! -e "$STEAMROOT/steamcmd.sh" ]; then
>    mkdir -p "$STEAMROOT/linux32"
>    # steamcmd.sh will replace these on first use
> -  cp @out@/share/steamcmd/steamcmd.sh "$STEAMROOT/."
> -  cp @out@/share/steamcmd/linux32/* "$STEAMROOT/linux32/."
> +  cd @out@/share/steamcmd && find . -type f -exec install -Dm 755 "{}" "$STEAMROOT/{}" \;

```suggestion
  cd @out@/share/steamcmd
  find . -type f -exec install -Dm 755 "{}" "$STEAMROOT/{}" \;
```

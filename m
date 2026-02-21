From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Sat, 21 Feb 2026 16:33:34 +0000
Message-ID: <338367.c3939059219@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-3939059219
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you are looking for at least some way to run winetricks, you can download the latest winetricks. `wget "https://raw.githubusercontent.com/Winetricks/winetricks/master/src/winetricks"` And manually edit it in the **winetricks_get_file_arch() function** set `_W_ob_output="3e"` for x86_64
> 
> This is what I've been using:
> 
> ```
> WINE_BIN=$(dirname $(readlink $(which wine)))/.wine /path/to/latest/winetricks
> ```

Thanks! This worked for me when using the latest version of winetricks on unstable

From: "66Leo66" <66Leo66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: bold text rendering issue due to incompatiblility with newer freetype
Date: Sat, 24 Feb 2024 04:28:03 +0000
Message-ID: <279314.c1962248968@nixpkgs.nixlore.dev>
In-Reply-To: <279314@nixpkgs.nixlore.dev>
References: <279314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279314#issuecomment-1962248968
X-GitHub-Login: 66Leo66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee WPS released new version `11.1.0.11719`. But their changelog [(zh)](https://linux.wps.cn/wpslinuxlog) [(en)](https://www.wps.com/whatsnew/linux/) didn't mention fixing this font issue, and I haven't tested the new vresion.

Also as per comments in [AUR](https://aur.archlinux.org/packages/wps-office-cn), there seemed to be enhanced signature check on download links (some hash/timestamp bullshit I think).
Header trick I mentioned in previous comments are no longer working.
AUR package bypassed it using a script to dynamically generate download link which, AFAIK, is Nix-unfriendly? (Hashed won't change of course but you'll need to generate urls on the fly. Will that break reproducibility or caching or something?)

---

**Update:** Ubuntu Kylin has deb package for wpsoffice in their repo, which is mirrored by multiple providers. Example: https://mirrors.aliyun.com/ubuntukylin/pool/partner/wps-office_11.1.0.11719_amd64.deb
I have confirmed that it's got the same hash for official website download. The problem might be, there's just cn version.

From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishu
Date: Tue, 14 May 2024 11:45:00 +0000
Message-ID: <311368.c2109993629@nixpkgs.nixlore.dev>
In-Reply-To: <311368@nixpkgs.nixlore.dev>
References: <311368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311368#issuecomment-2109993629
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I found the secret sause!
> 
> if you take the original link from here: [feishu.cn/api/package_info?platform=12](https://www.feishu.cn/api/package_info?platform=12)
> 
> ```
> {
>   "code": 0,
>   "message": "ok",
>   "data": {
>     "download_link": "https://lf9-ug-sign.feishucdn.com/ee-appcenter/923be831/Feishu-linux_arm64-7.11.9.deb?lk3s=fb957577\u0026x-expires=1715688830\u0026x-signature=3HVuuydL6wI7nYdhbHUHwpeeRgk%3D",
>     "qr_link": "",
>     "version_number": "Linux-arm64-deb@V7.11.9",
>     "weight": 701100920000,
>     "hash": "8d3ac85e628a0a6ac61e07e6b281bf08",
>     "release_time": "1711505186"
>   }
> }
> ```
> 
> and replace the domain:
> 
> [lf9-ug-sign.feishucdn.com/ee-appcenter/923be831/Feishu-linux_arm64-7.11.9.deb](https://lf9-ug-sign.feishucdn.com/ee-appcenter/923be831/Feishu-linux_arm64-7.11.9.deb)
> 
> with
> 
> [sf3-cn.feishucdn.com/obj/ee-appcenter/923be831/Feishu-linux_arm64-7.11.9.deb](https://sf3-cn.feishucdn.com/obj/ee-appcenter/923be831/Feishu-linux_arm64-7.11.9.deb)
> 
> It works \o/

IIIIIInteresting! That means we can easily automate the update logic into an update script and put that in `passthru.updateScript`! Huzzah!

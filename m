From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Wed, 22 May 2024 10:31:53 +0000
Message-ID: <310474.rc1609715441@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1609715441
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "todesk";
> +  version = "4.7.2.0";
> +
> +  src = requireFile {
> +    url = "https://dl.todesk.com/linux/todesk-v${version}-amd64.deb";
> +    sha256 = "sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=";
> +  };

我后来自己去研究了一下，果然是curl默认的user agent的问题，换一个类似于正常浏览器的user agent就没有问题了
```console
$ curl -O https://dl.todesk.com/linux/todesk-v4.7.2.0-amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1011  100  1011    0     0  10738      0 --:--:-- --:--:-- --:--:-- 10755

$ curl -A "Mozilla/5.0" -O https://dl.todesk.com/linux/todesk-v4.7.2.0-amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 60.2M  100 60.2M    0     0  7791k      0  0:00:07  0:00:07 --:--:-- 8135k
```
如果用curl默认的user agent的话，服务器会返回一个很奇怪的JS脚本，估计是防止自动下载用的
```html
<script>var _0x49a6=['wyeCN','4|2|0|3|1','wQzOV','split','iTyzs','pCQRM','cookie','location.href=location.href.replace(/[?|&]tads/,\x20\x27\x27)','WTKkN','bOYDu','dtzqS'];(function(a,c){var b=function(b){while(--b){a['push'](a['shift']());}};b(++c);}(_0x49a6,0x147));var _0x649a=function(a,c){a=a-0x0;var b=_0x49a6[a];return b;};function a(){var a={'WTKkN':188875613,'bOYDu':307283748,'dtzqS':function d(a,b){return a+b;},'wyeCN':1539320012,'pCQRM':function e(a){return a();}};var b=0x0;b+=a[_0x649a('0x0')];b+=a[_0x649a('0x1')];b=a[_0x649a('0x2')](b,a[_0x649a('0x3')]);function c(){var b={'wQzOV':_0x649a('0x4'),'iTyzs':function e(a,b){return a+b;}};var c=b[_0x649a('0x5')][_0x649a('0x6')]('|'),d=0x0;while(!![]){switch(c[d++]){case'0':a+=0xd9;continue;case'1':return a;continue;case'2':a+=0xa4;continue;case'3':a=b[_0x649a('0x7')](a,0x1c0);continue;case'4':var a=0x0;continue;}break;}}return a[_0x649a('0x8')](c),b;}document[_0x649a('0x9')]='__tst_status='+a()+'#;';setTimeout(_0x649a('0xa'),0x4b0);</script>
```
```suggestion
  src = fetchurl {
    url = "https://dl.todesk.com/linux/todesk-v${version}-amd64.deb";
    hash = "sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=";
    # Pretend to be a browser to circumvent redirect script
    curlOptsList = [ "--user-agent" "Mozilla/5.0" ]; 
  };
```

From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PureRef
Date: Fri, 18 Oct 2024 11:56:00 +0000
Message-ID: <349517.c2422299254@nixpkgs.nixlore.dev>
In-Reply-To: <349517@nixpkgs.nixlore.dev>
References: <349517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349517#issuecomment-2422299254
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they now hand out a "bad" download key if your user agent is cURL. Clearing the UA seems to work:

```shell
$ key=$(curl -H "User-Agent:" "https://www.pureref.com/download.php" --silent | grep '%3D%3D' | cut -d '"' -f2)                                                      
$ curl -L "https://www.pureref.com/files/build.php?build=LINUX64.Appimage&version=2.0.3&downloadKey=$key" --output PureRef-2.0.3_x64.Appimage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 28.7M  100 28.7M    0     0  18.3M      0  0:00:01  0:00:01 --:--:-- 28.6M
$ file PureRef-2.0.3_x64.Appimage 
PureRef-2.0.3_x64.Appimage: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
```

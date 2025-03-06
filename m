From: "dan-smetana" <dan-smetana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Thu, 06 Mar 2025 07:45:51 +0000
Message-ID: <386176.c2703061569@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2703061569
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec You can use this URL:  https://anysphere-binaries.s3.us-east-1.amazonaws.com/production/client/linux/x64/appimage/Cursor-0.46.9-3395357a4ee2975d5d03595e7607ee84e3db0f2c.deb.glibc2.25-x86_64.AppImage that I got from https://github.com/oslook/cursor-ai-downloads

I still can't install it though as it seems that the internal structure of the AppImage has changed.

See:
```
$ ls /nix/store/4clz9a1xjppljwcacs422x2var5gnpaa-cursor-0.45.14-extracted                                                                                                       
AppRun                  chrome_crashpad_handler  cursor.desktop  libEGL.so     libvk_swiftshader.so  LICENSES.chromium.html  resources.pak      v8_context_snapshot.bin
chrome_100_percent.pak  chrome-sandbox           cursor.png      libffmpeg.so  libvulkan.so.1        locales                 snapshot_blob.bin  vk_swiftshader_icd.json
chrome_200_percent.pak  cursor                   icudtl.dat      libGLESv2.so  LICENSE.electron.txt  resources               usr
```

```
$ ls /nix/store/0ir3vxpddaqa46xdzwflsclyap23dq7v-cursor-0.46.9-extracted
AppRun  co.anysphere.cursor.png  code.png  cursor.desktop  usr
```

It looks like the files are in /usr/share/cursor?

```
ls /nix/store/0ir3vxpddaqa46xdzwflsclyap23dq7v-cursor-0.46.9-extracted/usr/share/cursor 
chrome_100_percent.pak  chrome_crashpad_handler  cursor      libEGL.so     libGLESv2.so          libvulkan.so.1          locales    resources.pak      v8_context_snapshot.bin
chrome_200_percent.pak  chrome-sandbox           icudtl.dat  libffmpeg.so  libvk_swiftshader.so  LICENSES.chromium.html  resources  snapshot_blob.bin  vk_swiftshader_icd.json```

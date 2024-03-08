From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdownloader: init at 3.17.3
Date: Fri, 08 Mar 2024 12:38:58 +0000
Message-ID: <294059.c1985622230@nixpkgs.nixlore.dev>
In-Reply-To: <294059@nixpkgs.nixlore.dev>
References: <294059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294059#issuecomment-1985622230
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Due to the error I can't access the menu. Only option I have is try again button.
> 
> Ok basically it's not an auto-update issue (I tried turning auto-update on and the program still worked for me).
> 
> If the program can't find `yt-dlp` then it tries to download it from the internet. Weirdly your build can't find `yt-dlp` and it also can't access the internet. Something very strange is going on. Are you on linux x86? Many thanks!

yes, x86_64-linux.

it tries to download yt-dlp into the location of the binary

```
[pid 605369] openat(AT_FDCWD, "/nix/store/m6h6ay8i92ijn1lwkr6a4h0h1d5nav54-python3.11-yt-dlp-2023.12.30/bin/yt-dlp", O_WRONLY|O_CREAT|O_TRUNC|O_CLOEXEC, 0666) = -1 EROFS (Read-only file system)
```
(strace -f result/bin/ytdownloader)

check the code where it checks whether or not yt-dlp is already downloaded, there may be more to patch

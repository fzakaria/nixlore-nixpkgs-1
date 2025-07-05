From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Sat, 05 Jul 2025 16:24:25 +0000
Message-ID: <420685.c3039294238@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3039294238
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without evidence to the contrary I would say that this is a case of filesystem corruption, where the file has been replaced with one with identical size but all bytes zeroed. The previously mentioned command should detect this issue. Alternatively, try `hexdump -C $(which quicksand) | less`. The correct output should be something like this in the first line

```
00000000  7f 45 4c 46 02 01 01 00  00 00 00 00 00 00 00 00  |.ELF............|
```

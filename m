From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpeach: fix GCC 14 build
Date: Mon, 06 Jan 2025 18:14:36 +0000
Message-ID: <371495.r2532705683@nixpkgs.nixlore.dev>
In-Reply-To: <371495@nixpkgs.nixlore.dev>
References: <371495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371495#pullrequestreview-2532705683
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Instead of ignoring [cause of the error](https://hydra.nixos.org/build/282665543/nixlog/1/raw), we can just replace `error` with `perror`. The `error` function used here doesn't seem to be imported from the header file `<error.h>` for GLIBC. So `perror` will be fine.~~

![image](https://github.com/user-attachments/assets/7bf092f2-509c-46d5-872c-50de2abc5a9d)

~~A simple but careful `substituteInPlace` will suffice. Make sure to only replace `error()` calls and not touch `pd_error()`~~

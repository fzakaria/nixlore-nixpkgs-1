From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_asusctl_5.0.10_=E2=86=92_6.0.0?=
Date: Wed, 08 May 2024 00:11:36 +0000
Message-ID: <309474.c2099505027@nixpkgs.nixlore.dev>
In-Reply-To: <309474@nixpkgs.nixlore.dev>
References: <309474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309474#issuecomment-2099505027
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried updating this too, and encountered the same problem with 6.0.1.
> 
> Here's what I tried [JohnRTitor@86c0a4e](https://github.com/JohnRTitor/nixpkgs/commit/86c0a4e21ce6a581169d914f4af51b5ca9fff7a6), can be helpful for other users.
> 
> I tried using this from this thread: https://discourse.nixos.org/t/cargo-wants-to-update-lock-file-even-when-all-git-dependencies-have-provided-hashes/25405
> 
> ```
>   preConfigure = ''
>     sed -zi 's;"env_logger",\n "futures-lite 1.13.0",;  "env_logger",\n "futures-lite 2.3.0",;' Cargo.lock
>   '';
> ```
> 
> But that too, does not work. Perhaps it's time to ask upstream to update their lockfile.

I think `Cargo.lock` is updated, because when I manually build it, cargo leaves the lockfile untouched, which makes it really wierd.

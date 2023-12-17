From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: Init at 2.2.1
Date: Sun, 17 Dec 2023 00:35:23 +0000
Message-ID: <272554.c1858998803@nixpkgs.nixlore.dev>
In-Reply-To: <272554@nixpkgs.nixlore.dev>
References: <272554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272554#issuecomment-1858998803
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I tried packaging this from source, and actually got it to compile
It's very hacky but it compiles.
https://github.com/TomaSajt/nixpkgs/blob/7381e9d4187039192ed1be56ee5dfd14f836d9da/pkgs/by-name/ar/arduino-ide/package.nix
I have not done work on it for a while now, and it's pretty messy.

The sad thing is that there are undefined symbol errors being thrown when starting the app. 
The issue is with the packaged-together binaries, not being able to call those some v8 functions, like GlobalizeReference from [here](https://v8docs.nodesource.com/node-20.3/dc/d6f/namespacev8_1_1api__internal.html#a5ce9baa627026817141cdb277b334d5b)

probably has to do something with electron/node version mismatches. maybe somehow related to `electron rebuild` or `npm rebuild`, just guessing

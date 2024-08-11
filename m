From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lubelogger runs but several features (image & document uploads, authentication, etc.) are non-functional
Date: Sun, 11 Aug 2024 19:58:46 +0000
Message-ID: <333954.c2282872056@nixpkgs.nixlore.dev>
In-Reply-To: <333954@nixpkgs.nixlore.dev>
References: <333954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333954#issuecomment-2282872056
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to fix this. The issue is that lubelogger tries to read and write to the the content root directory. I set `DOTNET_CONTENTROOT` to `/nix/store/<hash>-lubelogger-1.3.5/lib/lubelogger`, which works perfectly for reading but as you noticed does not work for writing.

It's possible to replicate the way the Docker image works by copying the entire contents of that directory to the current directory, and then running lubelogger (without the `DOTNET_CONTENTROOT` variable set, which makes it look in the current directory). The problem with this is that if you *don't* copy those files, then lubelogger will fail entirely.

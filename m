From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 10:49:58 +0000
Message-ID: <381645.c2656211797@nixpkgs.nixlore.dev>
In-Reply-To: <381645@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645#issuecomment-2656211797
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add 
```nix
preBuild = ''
  substituteInPlace vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go \
    --replace-fail '!os.IsNotExist(err)' '!os.IsNotExist(err) && !os.IsPermission(err)'
'';
```

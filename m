From: "kevinastone" <kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: siege
Date: Wed, 03 Dec 2025 09:28:28 +0000
Message-ID: <286775.c3605890172@nixpkgs.nixlore.dev>
In-Reply-To: <286775@nixpkgs.nixlore.dev>
References: <286775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286775#issuecomment-3605890172
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this on macOS using the workaround in the home-brew formula:
```
    (pkgs.siege.overrideAttrs {
      # Borrowed solution from homebrew: https://github.com/Homebrew/homebrew-core/blob/1c7c95183c0984a84b1680422afab6578c300a27/Formula/s/siege.rb#L31
      CFLAGS = "-Wno-int-conversion";
    })
```

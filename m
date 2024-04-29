From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional Mesa error that breaks graphical acceleration
Date: Mon, 29 Apr 2024 18:42:45 +0000
Message-ID: <307807.c2083411425@nixpkgs.nixlore.dev>
In-Reply-To: <307807@nixpkgs.nixlore.dev>
References: <307807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307807#issuecomment-2083411425
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoa, I found a workaround

At least Xarcan, in my case, only used `libgbm.so` from `pkgs.mesa`, so solving the issue is a matter of adding `${pkgs.mesa}/lib/libgbm.so` to `LD_PRELOAD`. That way the error is gone.

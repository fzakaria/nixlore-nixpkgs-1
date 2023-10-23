From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 4.0.5 -> 4.1.0
Date: Mon, 23 Oct 2023 15:00:19 +0000
Message-ID: <261174.c1775403589@nixpkgs.nixlore.dev>
In-Reply-To: <261174@nixpkgs.nixlore.dev>
References: <261174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261174#issuecomment-1775403589
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7359dcf561157ea3dc8dd0eac465c2ec7ef7172c/pkgs/development/libraries/gettext/gettext-setup-hook.sh#L11-L17

Something like this should do the trick.

```nix
  postPatch = ''
    sed -i '45i set(CMAKE_REQUIRED_FLAGS "-lintl")' cmake/FindGettext.cmake
  '';
```

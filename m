From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Sun, 21 Jan 2024 17:47:42 +0000
Message-ID: <278343.c1902707995@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#issuecomment-1902707995
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could do

```nix
preConfigure = ''
  substituteInPlace autogen.sh \
    --replace "/usr/bin/aclocal" "${automake}/bin/aclocal"
'';
```

Automake might also be already included in `stdenv` but I'm not sure.

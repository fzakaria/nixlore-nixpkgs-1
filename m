From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uxplay: Correct nativeBuildInputs and buildInputs
Date: Mon, 19 Aug 2024 03:39:05 +0000
Message-ID: <335648.c2295605144@nixpkgs.nixlore.dev>
In-Reply-To: <335648@nixpkgs.nixlore.dev>
References: <335648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335648#issuecomment-2295605144
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can use be used to workaround darwin build:

```
  postPatch = ''
    substituteInPlace CMakeLists.txt --replace "APPLE" "FALSE"
    substituteInPlace lib/CMakeLists.txt --replace "APPLE" "FALSE"
    substituteInPlace renderers/CMakeLists.txt --replace "APPLE" "FALSE"
  '';
```

But I'm not sure if this is a correct approach.

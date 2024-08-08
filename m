From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update pyside2/shiboken2 and sip4 to Python 3.12
Date: Thu, 08 Aug 2024 05:24:18 +0000
Message-ID: <327976.c2274977353@nixpkgs.nixlore.dev>
In-Reply-To: <327976@nixpkgs.nixlore.dev>
References: <327976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327976#issuecomment-2274977353
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `cura`, `curaengine` and `python312Packages.uranium` fail on master, because `sip` does not support python3.12
- `natron` is marked as broken on master

So no new build failures :+1: 

EDIT:
`python3.12-libsavitar-4.12.0` (as a dependency for `cura` and `curaengine` ) and `python3.12-libarcus-4.12.0` (as a dependency for  `python312Packages.uranium`) fails with
```
ModuleNotFoundError: No module named 'distutils'
```

`natron` fails with
```
/build/source/build/Engine/Qt5/NatronEngine/app_wrapper.h:18:64: error: '::Effect' has not been declared
```

So, this can be addressed by the maintainer in a separate PR.

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Mon, 23 Dec 2024 12:00:20 +0000
Message-ID: <326699.c2559565661@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2559565661
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests hit a timeout on Darwin CI (and my local machine):

```
The following tests FAILED:
         21 - testprocess (Timeout)
Errors while running CTest
```

The test isn't stuck, it just takes abit longer to complete. Can be worked around [here](https://github.com/libsdl-org/SDL/blob/78cc5c173404488d80751af226d1eaf67033bcc4/test/CMakeLists.txt#L412) by patching in smth like `NONINTERACTIVE_TIMEOUT 30`, or raising the default timeout in general [here](https://github.com/libsdl-org/SDL/blob/78cc5c173404488d80751af226d1eaf67033bcc4/test/CMakeLists.txt#L610).

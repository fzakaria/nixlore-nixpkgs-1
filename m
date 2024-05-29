From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.30.06 -> 6.32.00
Date: Wed, 29 May 2024 12:18:24 +0000
Message-ID: <310309.c2137273311@nixpkgs.nixlore.dev>
In-Reply-To: <310309@nixpkgs.nixlore.dev>
References: <310309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310309#issuecomment-2137273311
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures seem related to the new version of `root` needing C++17 support, not just in its own build but when building reverse-dependencies as well (which include its headers)

PS: I checked, and `root` seems to do the right thing in the `.cmake` files it ships:
```
./ROOTUseFile.cmake:set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${ROOT_CXX_FLAGS}")
./ROOTUseFile.cmake:set(CMAKE_CXX_STANDARD ${ROOT_CXX_STANDARD})
./ROOTConfig.cmake:set(ROOT_CXX_STANDARD 17)
./ROOTConfig.cmake:set(ROOT_CXX_STANDARD 17)
```

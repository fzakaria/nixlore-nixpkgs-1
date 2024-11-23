From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: use numpy 1.x
Date: Sat, 23 Nov 2024 16:30:59 +0000
Message-ID: <358375.c2495531506@nixpkgs.nixlore.dev>
In-Reply-To: <358375@nixpkgs.nixlore.dev>
References: <358375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358375#issuecomment-2495531506
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that PR only builds because the default Python version is still 3.12.
`numpy = if self.pythonOlder "3.13" then numpy_1 else numpy_2;`

(I should also mention that I built on the staging branch, where this is no longer conditional on the Python version)

The relevant file has also not been updated upstream https://github.com/blender/blender/commits/v4.3.0/extern/audaspace/bindings/python/PySound.cpp

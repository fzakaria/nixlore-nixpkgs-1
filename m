From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynvml: remove dependency on cudatoolkit
Date: Mon, 04 Mar 2024 06:34:12 +0000
Message-ID: <293036.c1975829438@nixpkgs.nixlore.dev>
In-Reply-To: <293036@nixpkgs.nixlore.dev>
References: <293036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293036#issuecomment-1975829438
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without `cudatoolkit` `pynvml.nvmlInit()` throws an error due to missing `libnvidia-ml.so.1`, so I think the proposed change doesn't make sense.

At most that would make it a build- or check-time input, since cudatoolkit only provides a non-functional stub library. For actual use you need the library that is a part of the runtime driver. (/run/opengl-deiver/lib)

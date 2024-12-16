From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Mon, 16 Dec 2024 15:04:14 +0000
Message-ID: <359126.c2545867255@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2545867255
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1) forces by default usage of IDA libraries (which some users **can't get**)
> 
> 2) even if we make IDA support  optional, it's near impossible to add UI to #355232, while is quite easy to add headless to this PR.

You can perfectly disable IDA by setting the ENABLE_IDA CMake flag to false. I set it to true by default for some reason though I didn't mean to do so.

Plus, my PR already builds a headless version of bindiff — it will error out when the `--ui` flag is passed since it can't find the UI jar, but other than that it works just fine. We can simply default to not building the UI, and maybe expose an alias like `bindiff-with-ui` if users want to opt into that

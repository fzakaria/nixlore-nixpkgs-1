From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-games: init at 1.10.2
Date: Tue, 09 Apr 2024 15:59:32 +0000
Message-ID: <301397.c2045551881@nixpkgs.nixlore.dev>
In-Reply-To: <301397@nixpkgs.nixlore.dev>
References: <301397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301397#issuecomment-2045551881
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand how it remains binary compatible with rofi. For example, rofi and rofi-wayland are currently incompatible, so all libraries written in C need to be built again with rofi-wayland instead of rofi as a dependency. But this package does not introduce any additional dependencies. The rofi-mode it relies on also doesn't seem to have anything to do with a build of rofi.

Apparently this line was supposed to do the version detection of rofi, conditionally setting the `rofi_next` flag.
https://github.com/Rolv-Apneseth/rofi-games/blob/e4dca5222133c7c8956c42cc58b6dd27d5e8656c/justfile#L30
however, I'm doing a custom build and install, so it doesn't trigger.

Should I just introduce a `.override`-able flag or should I expect the `rofi` to be passed with `.override` and use the detection in the `justfile`?

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-games: init at 1.10.2
Date: Tue, 09 Apr 2024 16:35:21 +0000
Message-ID: <301397.c2045623495@nixpkgs.nixlore.dev>
In-Reply-To: <301397@nixpkgs.nixlore.dev>
References: <301397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301397#issuecomment-2045623495
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `just` should have some command line options to edit or override those args. Will look into it tomorrow.

The build phase only calls `just` with the `justFlags` as the inputs.
https://github.com/NixOS/nixpkgs/blob/97d675f41172e88f1339513eaff0b84f996e6230/pkgs/by-name/ju/just/setup-hook.sh#L7

However, `justFlags` is used in all other phases too, which would mean that the install phase would do `just build install`, which is weird

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos-container,lsb-release}: use `substitute` rather than `substituteAll`, fix cross-compilation
Date: Tue, 02 Apr 2024 13:13:44 +0000
Message-ID: <300322.c2032008870@nixpkgs.nixlore.dev>
In-Reply-To: <300322@nixpkgs.nixlore.dev>
References: <300322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300322#issuecomment-2032008870
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `shell` substitutions look like the value would come from `buildPlatform`, not `hostPlatform` (the default) like the other substitutions. Does it really exist? `hello.drvPath` doesn't have it. Otherwise I wouldn't be surprised if these packages were broken when cross-compiled.

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FreeShow
Date: Sun, 05 May 2024 21:20:30 +0000
Message-ID: <309046.c2094954879@nixpkgs.nixlore.dev>
In-Reply-To: <309046@nixpkgs.nixlore.dev>
References: <309046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309046#issuecomment-2094954879
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a small inspection here are some difficulties that will have to be overcome to package from source:
- package-lock.json is missing
  - we could generate it manually or ask upstream to do so
- there's a git dependency: `grandiose`, which `buildNodePackage` doesn't really handle well.

However, you we could probably just wrap the prebuilt `AppImage`, which is much easier, though I like it better when it's source-built

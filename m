From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] `buildDotnetModule`: add support for installing pre-release tools
Date: Mon, 03 Feb 2025 20:20:44 +0000
Message-ID: <378692.c2631990483@nixpkgs.nixlore.dev>
In-Reply-To: <378692@nixpkgs.nixlore.dev>
References: <378692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378692#issuecomment-2631990483
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only does this change allow installing pre-release versions, but it also pins the tool version, improving the reproduceability that we strive for in NixOS.

A downside I can foresee is that any dotnet-tool that would not have an up-to-date version number in nixpkgs, would get downgraded on the end-user's machine when they update. Probably not likely to happen as nixpkgs are updated automatically.

So yes, I can only see good reason to backport this.

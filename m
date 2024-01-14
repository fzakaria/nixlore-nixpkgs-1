From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.afdko (with utf8cpp 4.0.4+)
Date: Sun, 14 Jan 2024 01:49:33 +0000
Message-ID: <278546.c1890819146@nixpkgs.nixlore.dev>
In-Reply-To: <278546@nixpkgs.nixlore.dev>
References: <278546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278546#issuecomment-1890819146
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs#python3Packages.afdko --rebuild` still fails after the revert, but the package is cached and works.

I think afdko broke due to some impurity (test which needed the year to be 2023? :thinking: ) and the old cached build is ok, the utf8cpp bump wasn't the cause of the issue but made it visible by causing a rebuild.

That or it's inconsistent and succeeds sometimes.

@wegank

From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Sun, 02 Jun 2024 20:14:25 +0000
Message-ID: <292450.c2144007664@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-2144007664
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problems as @pbek, I think, when I upgraded to 24.05 this weekend. I switched to plasma6 at the same time. From reading this discussion, I found `QMYSQL` in my `akonadiserverrc`, but I think the `ServerPath` entry had the old mariadb derivation. Or I needed to add `kdePackages.akonadi` and `kdepim-runtime` separately to `kmail`. (Though, if that's the case, why doesn't Nix take care of that?) At least one of those fixes lets me read my email again.

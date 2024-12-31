From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Tue, 31 Dec 2024 18:00:32 +0000
Message-ID: <368048.rc1900217844@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1900217844
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/splice-argv.patch b/pkgs/by-name/ta/tabby-terminal/splice-argv.patch
> @@ -0,0 +1,17 @@
> [...]
> + import { app } from 'electron'
> + 
> + export function parseArgs (argv: string[], cwd: string): any {
> +-    if (argv[0].includes('node')) {
> +-        argv = argv.slice(1)
> +-    }
> ++
> ++    // This is because we are running with electron

makeWrapper has a thing to set argv0, with that this patch will very likely be unnecessary

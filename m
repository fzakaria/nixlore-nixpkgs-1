From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Wed, 09 Apr 2025 19:23:27 +0000
Message-ID: <397240.c2790774863@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#issuecomment-2790774863
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No `gs` in path. Looking at sources, the case for gs is much narrower than one could imagine.
 * pgf backend can use gs to render to png (users of this already need to manually add texlive)
 * ps backend will use gs to filter PostScript, but only if `mpl.rcParams["ps.usedistiller"] == 'ghostscript'` is set (`None` is default)
 
We should proceed with the removal of `ghostscript`.

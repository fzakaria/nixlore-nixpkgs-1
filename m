From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Tue, 16 Jan 2024 06:32:22 +0000
Message-ID: <281213.c1893145664@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1893145664
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like these are broken after
> https://github.com/NixOS/nixpkgs/pull/279138
> https://github.com/NixOS/nixpkgs/pull/279143
> 
> (somewhat suspicious that it built on the PR?)

Actually, it still builds fine on master after these two were merged. Something else must have happened (in addition). I tried to bisect, but there was a staging merge in between and most of the commit are broken in other ways...

**Edit:** After some more bisecting, it seems like https://github.com/NixOS/nixpkgs/commit/17cf061755b2dfe62038f72a6526657a802295a6 is the first broken commit (last staging-next cycle). Both parents build fine, and master builds up to the point where staging-next was merged.

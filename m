From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: replace inkscape with cairosvg for build issues
Date: Mon, 23 Sep 2024 15:53:24 +0000
Message-ID: <343629.c2368707440@nixpkgs.nixlore.dev>
In-Reply-To: <343629@nixpkgs.nixlore.dev>
References: <343629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343629#issuecomment-2368707440
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For background: The reason this build fails on MacOS ("Darwin") is that the build software uses an isolated sandbox that doesn't have access to the underlying OS features. On Darwin, the Inkscape calls break with "can't access SystemAppearance" (probably the OS' own font management.)

Cairo comes with its own font management so the OS error never happens.

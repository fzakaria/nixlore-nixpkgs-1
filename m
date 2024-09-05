From: "pdietl" <pdietl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Thu, 05 Sep 2024 23:31:06 +0000
Message-ID: <334969.c2332892610@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2332892610
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was my concern exactly and why I thought about maybe making the change in patchelf itself. It's tricky to do these checks in pure bash, since I have to parse the byte order and look for a dynamic section. 

I'm thinking it makes more sense to change patchelf.

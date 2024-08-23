From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Fri, 23 Aug 2024 20:59:31 +0000
Message-ID: <324018.c2307803091@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#issuecomment-2307803091
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 : thanks for the review ! It makes more sense now.

it is now required to set an environment variable for gepetto-viewer to find its gepetto-viewer-corba plugin, but I guess this is fine. I've updated the flake in OP with this.

But I got a very very strange error: on aarch64-darwin, the Qt hook did not want to work until I found https://github.com/NixOS/nixpkgs/pull/138334 and added `export LC_ALL=C`. And I don't think it was the case 2 weeks ago :/

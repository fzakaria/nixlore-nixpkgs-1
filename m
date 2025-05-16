From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnat14Packages.gnatprove
Date: Fri, 16 May 2025 10:24:21 +0000
Message-ID: <407510.c2886317278@nixpkgs.nixlore.dev>
In-Reply-To: <407510@nixpkgs.nixlore.dev>
References: <407510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407510#issuecomment-2886317278
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the `gnat.cc.version` formal has changed. It now has some date appended. So `14.2.1 -> 14.2.1.20250322`. 
Since gnatprove uses this version to extract parts of the gnat/gcc source this now fails. 

https://github.com/NixOS/nixpkgs/commit/0d933223a8b61265c6b3d05d90b2a3c523b58f1c   introduced the name change

Working on a fix

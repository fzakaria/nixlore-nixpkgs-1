From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add systemd dependencies for depends
Date: Mon, 15 Jan 2024 11:54:00 +0000
Message-ID: <273642.c1892024615@nixpkgs.nixlore.dev>
In-Reply-To: <273642@nixpkgs.nixlore.dev>
References: <273642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273642#issuecomment-1892024615
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I like the idea of chrooting the mount in principle, but it's complicated significantly by mount helpers which need to be exec'd (how do you ensure that they're there? how do you find them (especially in our non-FHS case)? and what if you want to use the helpers from the initrd?). I've spent some time thinking about the problem and the only real conclusion I've drawn so far is that the design of mounts and mount namespaces just kind of sucks for what we want to do :(

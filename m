From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Mon, 06 May 2024 04:54:09 +0000
Message-ID: <309388.c2095196251@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2095196251
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on 6.8.9 kernel and I have no trouble booting. Could be related to your specific configuration.

First test if it's actually coming from bcachefs-tools, I'll recommend pinning *only* bcachefs-tools to the previous version [like this](https://github.com/JohnRTitor/nix-conf/commit/b8577c22302dfd1226c1e55a634a10c8ef110e6e), and use an [overlay](https://github.com/JohnRTitor/nix-conf/blob/911493dc2813ecd7af21cbd7d45aa686e646eca7/configuration.nix#L43) to fetch system bcachefs-tools from that nixpkgs commit.

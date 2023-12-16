From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: adjust maxAttachmentSize, clarify documentation
Date: Sat, 16 Dec 2023 04:09:14 +0000
Message-ID: <271968.c1858708170@nixpkgs.nixlore.dev>
In-Reply-To: <271968@nixpkgs.nixlore.dev>
References: <271968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271968#issuecomment-1858708170
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out what's actually happening here is that base64 encoding of the attachment adds some overhead [(33%-37% according to wikipedia)](https://en.wikipedia.org/w/index.php?title=Base64&oldid=1186736962)

So the comment is what's misleading here, as @h7x4 found out in https://github.com/roundcube/roundcubemail/issues/7979#issuecomment-808879209 while we were digging for the place in roundcube that did this 70% reduction

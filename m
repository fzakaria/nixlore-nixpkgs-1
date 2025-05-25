From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Sun, 25 May 2025 08:28:01 +0000
Message-ID: <409348.c2907689320@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2907689320
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeh this has been a long standing issue. I think you can somewhat alleviate this issue by ordering your service after `nss-user-lookup.target` but ideally service users would start resolving earlier. As for upstream systemd having to order after this unit is not required as far as I know. we've had various ideas to fix this issue including socket activation and moving nsncd earlier into the boot chain but those are not implemented yet iirc. 

@flokli

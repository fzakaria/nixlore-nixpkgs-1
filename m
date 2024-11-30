From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 30 Nov 2024 10:39:10 +0000
Message-ID: <353651.c2508917758@nixpkgs.nixlore.dev>
In-Reply-To: <353651@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#issuecomment-2508917758
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I just remembered that we could do this whole socket thing via tmpfilesd so that the service runs always with DynamicUser and only the RuntimeDir has to share a group with the reverse proxy

Do you have an example what this would look like? And wouldn't we still have to make conduwuit a member of this group (in which case I wonder how DynamicUser would still work)?

Edit: Instead of tmpfiles.d, couldn't we also use `setfacl` in `ExecStartPre` to give a specific user/group access to the RuntimeDirectory? That way, it's ensured the RuntimeDirectory already exists when we want to change its permission and we can still rely on the DynamicUser

Edit 2: Hm, apparently not, I can't seem to modify ACL for `/run/conduwuit` inside `ExecStartPre`

Edit 3: Couldn't get it to work with tmpfiles either, so I'll leave it as is. Feel free to open a follow-up PR in the future.

From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Sat, 24 May 2025 15:40:23 +0000
Message-ID: <409348.c2906897229@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2906897229
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried to deploy the configuration to the same machine again but it didn't fail and deployed successfully.
> 
> Maybe it's because on the first attempt to apply the change systemd created the missing user and on the second attempt change application did not fail due to the rollback after the first change application attempt leaving the trace of the missing user behind.
> 
> I have no idea if that is what actually happened but sounds plausible.
> 
> I guess I can't keep this issue open when I can't even reproduce the issue myself. But when you have time please check what could be the cause of this non-atomic NixOS behavior.

Anecdotally, experiencing the same behavior.  `install: invalid user 'glance'` followed by `FileNotFoundError: [Errno 2] No such file or directory: '/run/glance/glance.yaml'` in glance-start-pre leading to failed start; succeeds upon restarting the glance unit.

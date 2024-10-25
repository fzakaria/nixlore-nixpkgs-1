From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix more permissions errors
Date: Fri, 25 Oct 2024 17:43:46 +0000
Message-ID: <351225.c2438432214@nixpkgs.nixlore.dev>
In-Reply-To: <351225@nixpkgs.nixlore.dev>
References: <351225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351225#issuecomment-2438432214
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to worry about ACLs being available on the filesystem? I only see one existing call to setfacl in nixos/.

I think that every fs under the sun has them in 2024. That said, if we wanted to be really careful, I could use `chgrp`+`chmod` for the files in /etc and the ACLs only on `/run/resolvconf`. This is guaranteed to be on tmpfs, which does support them.

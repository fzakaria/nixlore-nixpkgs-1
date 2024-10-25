From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix more permissions errors
Date: Fri, 25 Oct 2024 17:57:41 +0000
Message-ID: <351225.c2438454125@nixpkgs.nixlore.dev>
In-Reply-To: <351225@nixpkgs.nixlore.dev>
References: <351225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351225#issuecomment-2438454125
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, if we wanted to be really careful, I could use chgrp+chmod for the files in /etc and the ACLs only on /run/resolvconf. This is guaranteed to be on tmpfs, which does support them.

I think if it can be done robustly with basic permissions, there's an argument for using them: ease of inspection with `ls`, compatibility with tar, etc.

Using it on `/run/` seems fine.

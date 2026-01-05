From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Mon, 05 Jan 2026 21:36:31 +0000
Message-ID: <346922.c3712170876@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3712170876
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first case happens when someone has enabled pam_umask by adding the PAM rule themselves. This configuration would work for them (because they want 077), but step (3) would break it for them. While it's true the user would be doing something off the beaten path with PAM by adding their own pam_umask rule, they are still not expecting the security.loginDefs defaults to change on them in a way that breaks their system.

Yeah, good point. I didn't take into account that someone might add the PAM rule themselves.

> No, I think we should keep them split

I agree then. I'll unlink this issue from my PR too since it tracks the broader discussion. (Maybe we should also retitle it?)

From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab fails to create backups
Date: Mon, 30 Oct 2023 19:42:51 +0000
Message-ID: <264392.c1785921551@nixpkgs.nixlore.dev>
In-Reply-To: <264392@nixpkgs.nixlore.dev>
References: <264392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264392#issuecomment-1785921551
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, neat. I initially suspected the NixOS test might be doing it as root which avoids the problem, but it looks like it's going through the systemd unit, so that's good.

A/the commit of my configuration where GitLab is exhibiting this problem is here, pointing at the directory containing my GitLab configuration: https://or.computer.surgery/charles/servy-fleet/-/tree/9480f67cee8e35c7a55a5d30894ccfb85bdf85d1/config/gitlab

The only thing that really jumps out to me is that I'm overriding the linux user and group from `gitlab` to `git`.

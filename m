From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Tue, 16 Jul 2024 09:05:18 +0000
Message-ID: <296691.c2230392842@nixpkgs.nixlore.dev>
In-Reply-To: <296691@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#issuecomment-2230392842
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what is the benefit of wrapping the command with systemd-inhitbit instead of preventing sleep like this:
> ...
> I would assume it does not show up in systemd-inhibit that way, but is that really of that much use?

Another benefit is, that if I execute `systemctl suspend`, systemd tells me that there is an inhibitor instead of not giving any output and seemingly hanging.
What is an advantage of the `before`/`wantedBy` relation over the wrapped version?

Thanks for pointing out the issue with the test, I was only seeing the succeeded test tbh.
Will look into that.

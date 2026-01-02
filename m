From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Fri, 02 Jan 2026 08:36:56 +0000
Message-ID: <378535.c3704753646@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-3704753646
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing that systemd essentially doesn't have a timeout for their dbus clients (e.g. systemctl), see https://github.com/systemd/systemd/blob/944ae1286b6e901505bec809cfbb75093a0b9320/src/shared/bus-wait-for-jobs.c#L135. That's probably the right route to go, but it would be great to have a reproducer so we can add a test case.

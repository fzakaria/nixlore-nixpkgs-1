From: "sysvinit" <sysvinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: restart mailman service on failure
Date: Wed, 18 Oct 2023 08:10:24 +0000
Message-ID: <261770.c1767915140@nixpkgs.nixlore.dev>
In-Reply-To: <261770@nixpkgs.nixlore.dev>
References: <261770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261770#issuecomment-1767915140
X-GitHub-Login: sysvinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mailman service has `Type=forking`, so systemd detects readiness based on the parent process exiting after forking a child. From [systemd.service(5)](https://www.freedesktop.org/software/systemd/man/systemd.service.html):

> If set to forking, it is expected that the process configured with ExecStart= will call fork() as part of its start-up. The parent process is expected to exit when start-up is complete and all communication channels are set up. The child continues to run as the main service process, and the service manager will consider the unit started when the parent process exits.

I'm encountering situations where mailman starts up slowly and the parent process does not exit before systemd reaches its startup timeout, so the entire cgroup gets killed, and the service is marked as timed out on startup. Attempting to restart the service would be useful for recovering more gracefully from this situation.

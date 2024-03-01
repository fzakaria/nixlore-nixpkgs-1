From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-utils: fix aa-remove-unknown read check
Date: Fri, 01 Mar 2024 10:41:45 +0000
Message-ID: <285915.c1972950192@nixpkgs.nixlore.dev>
In-Reply-To: <285915@nixpkgs.nixlore.dev>
References: <285915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285915#issuecomment-1972950192
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on nixos-unstable and still occasionally get this error:
```
Mär 01 11:33:11 nixos aa-remove-unknown[13166]: ERROR: Unable to read apparmorfs profiles file
Mär 01 11:33:11 nixos systemd[1]: apparmor.service: Control process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ An ExecReload= process belonging to unit apparmor.service has exited.
░░
░░ The process' exit code is 'exited' and its exit status is 1.
Mär 01 11:33:11 nixos systemd[1]: Reload failed for Load AppArmor policies.
░░ Subject: A reload job for unit apparmor.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A reload job for unit apparmor.service has finished.
░░
░░ The job identifier is 1277 and the job result is failed.
```

However, it does not happen on every rebuild and i haven't identified a pattern so far.

Should this have been fixed by this PR or is there another cause for this error? I noticed that https://github.com/NixOS/nixpkgs/pull/283900 is still open - would this PR solve this error?

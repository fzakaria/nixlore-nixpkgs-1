From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Mon, 21 Oct 2024 12:55:30 +0000
Message-ID: <348701.c2426595512@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701#issuecomment-2426595512
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry in advance if you're not keen on feedback yet, I'm just trying to save time/effort.)

+1 to hardening services. I'm a fan of using systemd-analyze to guide this, and have done this in https://github.com/NixOS/nixpkgs/pull/255227 .

However, I might be missing something, but I think systemd hardening of sshd.service will apply to both sshd-itself, and to sshd sessions (i.e. administrators doing a remote login).

Consider the following two commits from this PR:
* https://github.com/NixOS/nixpkgs/pull/348701/commits/96b848a16d72f47cb3f85698f7cf031d809f5cc9 which disallows using `reboot(2)`. This will prevent administrators from executing `reboot` over SSH.
* https://github.com/NixOS/nixpkgs/pull/348701/commits/cb96a48dc7fdfd27f9e2d2f16cce2a36bb616b97 which disallows chown. This will prevent administrators from managing file permissions with `chmod` over SSH.

The same reasoning applies to all privileges. Remote administration as we know it inevitably involves ~all privileges, and so it's no surprise that `systemd-analyze security` flags this service as high risk, but there's no avoiding that.

This is likely also why [Debian](https://salsa.debian.org/ssh-team/openssh/-/blob/master/debian/systemd/ssh.service?ref_type=heads) and [Fedora](https://src.fedoraproject.org/rpms/openssh/blob/rawhide/f/sshd.service) also don't apply systemd hardening to sshd.

All is not lost, however. OpenSSH implements privilege separation, in which it forks different processes: pre-auth processes which are sandboxed, and post-auth session processes which run as the auth'd user (e.g. root, with all privileges). http://www.citi.umich.edu/u/provos/papers/privsep.pdf and https://github.com/openssh/openssh-portable/blob/master/sandbox-seccomp-filter.c have more info there.

It's a shame that `systemd-analyze security` is not able to account for that. I guess this is a limitation of `systemd-analyze security`, in which it's only able to see its own sandboxing, and that's only viable if the service's security boundaries fits systemd's model. It would be nice if there was a similarly friendly tool that used runtime information of running processes.

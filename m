From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sun, 21 Jan 2024 05:18:39 +0000
Message-ID: <282361.c1902514723@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902514723
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefossguy what does */etc/resolv.conf* point to inside the container?
Without further testing I'd assume that either in that specific setting (or maybe just the general default) the host *resolv.conf* gets copied into the container verbatim which would break DNS resolution if the container has its own network namespace (i.e. anything but `--net=host`) since it cannot reach the host's localhost (since it has its own).

Looking at `podman-run(1)` it says this:

> Several files will be automatically created within the container. These include /etc/hosts, /etc/hostname, and /etc/resolv.conf to manage networking.  These will be based on the host’s version of the files, though they can be customized with options (for example,  `--dns`  will  override  the  host’s  DNS  servers  in the created resolv.conf).

Which would point the same direction.

Both DNS and networking in general are a very complex topic in any kind of infrastructure that is not Link-Layer bound, which is the case for qemu using slirp and containers of any variety (LXC, OCI, nspawn).
As a rule of thumb all virtualization software has knobs to turn and twist for these cases and to find a solution that fits your use-case usually hinges more on the virtualization software than the host system, so it's often more viable to check with the requirements pertaining to network on the virtualization side before looking at the host.

For instance in this case if you're using something on top of podman (such as a form of `*-compose`) then that solution probably has some orchestration abilities to aid with this, otherwise podman itself has the above mentioned options to tweak it manually on invocation. Any host-side solution offering both the host-local caching and/or proxying so desired in mobile scenarios will likely require rebinding (ideally with appropriate ACLs or firewalling since DNS is known to be used for amplification attacks) so as to not bind on a local-scoped address (e.g. switching from `::1`/`127.0.0.1` to ULA/RFC 1918 addresses) and deploying a *resolv.conf* which remains valid even when copied into the container. Or you could run your container in the host network namespace if you don't require separation on that level.

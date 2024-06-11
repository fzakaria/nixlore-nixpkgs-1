From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hostname being set too late during bootup causes mismatching log metadata.
Date: Tue, 11 Jun 2024 19:02:06 +0000
Message-ID: <318907.c2161424421@nixpkgs.nixlore.dev>
In-Reply-To: <318907@nixpkgs.nixlore.dev>
References: <318907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318907#issuecomment-2161424421
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read the code correctly, journald reads the hostname from /proc: `server_init()`->`server_open_hostname()`:

https://github.com/systemd/systemd/blob/9afc6ac87c01c70917e996e7d3e2d381bf2b4f07/src/journal/journald-server.c#L2030-L2033

So the hostname needs to be set system-wide before journald starts up. Systemd does this in `main()`->`initialize_runtime()`->`hostname_setup()`:

https://github.com/systemd/systemd/blob/9afc6ac87c01c70917e996e7d3e2d381bf2b4f07/src/shared/hostname-setup.c#L158-L211

So on bare metal we can either set `systemd.hostname` on the kernel cmdline or `/etc/hostname` it seems.

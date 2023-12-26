From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Tue, 26 Dec 2023 23:04:44 +0000
Message-ID: <271067.c1869812761@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1869812761
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid, that simply making systemd-tmpfiles dependent on FS mounts will potentially introduce locking of OS booting,

systemd-tmpfiles [already depends on local-fs.target](https://github.com/systemd/systemd/blob/main/units/systemd-tmpfiles-setup.service#L15)

However, to make local-fs.target correctly REactivate, you need to add an additional dependency on `sysinit-reactivation.target` to it.

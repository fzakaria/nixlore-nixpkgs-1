From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: NixOS options to create Samba share path if do not exist
Date: Wed, 10 Jul 2024 15:16:00 +0000
Message-ID: <326121.c2220783350@nixpkgs.nixlore.dev>
In-Reply-To: <326121@nixpkgs.nixlore.dev>
References: <326121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326121#issuecomment-2220783350
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there something I need to clarify? I can try rewording it maybe if you quote it.


Regarding the second statement, there's a number of reasons:
1. `systemd-tmpfiles` is invoked *after* the NFS and Samba shares are created. This means that the NFS and Samba share options will error out without building correctly. If the directory paths are created ahead of time, the NFS and Samba services will correctly bind to the export path.
2. Any configuration should be reproducible in NixOS without external factors. If it is not possible in the current state, this should probably be fixed.


If this was possible with `tmpfiles`, I would agree with you that this is up to user configuration instead of the responsibility of NixOS. But in the current state, this is not true. I can see where you're coming from though.

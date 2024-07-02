From: "matzf" <matzf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: use RuntimeDirectory instead of StateDirectory
Date: Tue, 02 Jul 2024 11:30:30 +0000
Message-ID: <323200.c2202880279@nixpkgs.nixlore.dev>
In-Reply-To: <323200@nixpkgs.nixlore.dev>
References: <323200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323200#issuecomment-2202880279
X-GitHub-Login: matzf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, my telediagnosis referred to the somewhat generic error messages in the control service log that you shared (here and in the chat) that indicate some connectivity issues during the SCION path discovery processes. Such failures of the underlying network can occur for any number of reasons; in SCIONLab, starting the router before establishing VPN connection is a particularly frequent case of such a connectivity problem.

Corrupt databases was not at all what I was referring to.
Furthermore, I'm not sure whether a 0 byte write-ahead-log "wal" file is (necessarily) a corrupt database. This could also "just" mean that there have not been any writes to the database since the last checkpoint.
While it's of course not impossible that the files do end up being corrupt, sqlite has an excellent track record for not creating invalid files even on a hard shutdown.
It's quite possible that the information contained in the database is entirely valid, but leads to different behavior which in your case leads to the path discovery not working. Good that you found a workaround for your problem by removing these cache files, even if this might not address the actual cause.

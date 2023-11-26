From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init programs.gns3
Date: Sun, 26 Nov 2023 15:33:11 +0000
Message-ID: <270005.c1826814745@nixpkgs.nixlore.dev>
In-Reply-To: <270005@nixpkgs.nixlore.dev>
References: <270005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270005#issuecomment-1826814745
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @AndersonTorres for the explanation. I was not aware of the difference. `nix` is in dire need of a linter like `clippy` for rust that is run on all PRs by the CICD, but that's a topic for another time.

@h7x4 the other PR adds a systemd service for the gns3 server, which is good if you have a separate machine for the gns3 server and want to access it from clients on separate machines running the gns3 GUI client. For a local machine, a constantly running gns3 server is unnecessary.

The usecase for this PR is a user looking to have all dependencies for the GUI client and a local gns3 server.
gns3-gui starts the server when needed and stops it (configured to do so by default) when exited. The server is run with user running gns3-gui.  
The GUI also has additional dependencies (a terminal emulator and telnet, and a remote desktop client for nodes that are accessible with VNC).

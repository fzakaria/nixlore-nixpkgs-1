From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Build remote server
Date: Wed, 01 Jan 2025 15:26:47 +0000
Message-ID: <366966.c2567050432@nixpkgs.nixlore.dev>
In-Reply-To: <366966@nixpkgs.nixlore.dev>
References: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966#issuecomment-2567050432
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the server on the NixOS machine that runs the Zed GUI has little value. Uploading this server binary to the target server would mean the store paths it depends on would be missing on the target machine. We can only offer packaging the remote server (e.g. as `zed-editor.remote-server`), which then has to be manually installed and symlinked into `~/.zed_server` on the target machine before connecting.

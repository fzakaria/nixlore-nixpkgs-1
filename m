From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sat, 18 May 2024 00:25:55 +0000
Message-ID: <287236.c2118524206@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2118524206
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabling `ui.enable`, only the `netbird-<name>` is added to the system path. The ui wrapper `netbird-ui-<name>` will not be easily accessible, except for the old `netbird.enable` where you add an explicit "as-default" wrapper.

And you currently cannot run more than one `ui` (if you have multiple clients), because the client wants to own `/tmp/wiretrustee.pid` (which is a bit weird), which especially causes problems when two users want to use netbird. The second user cannot start the ui because the file is already owned by the first user

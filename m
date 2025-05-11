From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Sun, 11 May 2025 16:28:20 +0000
Message-ID: <367552.c2869967699@nixpkgs.nixlore.dev>
In-Reply-To: <367552@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#issuecomment-2869967699
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm seems like it. The fix in 5.5.2 was to move that dbus code to another process (a child process) that runs the included program `gsr-dbus-server`. Normally a child process doesn't inherit the capability of the parent process since it has cap_sys_nice+ep as opposed to cap_sys_nice+eip.

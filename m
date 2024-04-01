From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deepin not launching programs
Date: Mon, 01 Apr 2024 05:35:55 +0000
Message-ID: <300256.c2029192649@nixpkgs.nixlore.dev>
In-Reply-To: <300256@nixpkgs.nixlore.dev>
References: <300256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300256#issuecomment-2029192649
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue, but I've encountered similar problems before, it should fixed in https://github.com/linuxdeepin/dde-application-manager/pull/165

`dde-application-manager` will launch the application through systemd，and systemd will search for executable files in `ExecSearchPath` instead of `PATH`. So `dde-application-manager` will listen to the systemd environment variable and synchronize `PATH` to `ExecSearchPath`

You should check the `systemd` environment variables and logs to confirm that the PATH is set correctly

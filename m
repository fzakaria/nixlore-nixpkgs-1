From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mealie failing to launch with `PermissionError: [Errno 13] Permission denied: '/run/secrets'` after updating to 1.9.0
Date: Sat, 22 Jun 2024 15:47:51 +0000
Message-ID: <321623.c2184078769@nixpkgs.nixlore.dev>
In-Reply-To: <321623@nixpkgs.nixlore.dev>
References: <321623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321623#issuecomment-2184078769
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on VM, works fine with the base configuration.
The problem comes from the `credentialsFile = config.sops.templates.mealie-secrets.path;` part of your configuration, it seams that you need the setup the user `mealie` to get access to the `/run/secret` directory.
I'm not familiar with `sops`, is there a group you could add the user `mealie` to so that it can access the directory ?

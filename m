From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak3_server: Refusing to build due to the service restarting too much
Date: Wed, 19 Feb 2025 04:13:41 +0000
Message-ID: <383194.c2667466861@nixpkgs.nixlore.dev>
In-Reply-To: <383194@nixpkgs.nixlore.dev>
References: <383194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383194#issuecomment-2667466861
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disregard. Teamspeak didn't have permissions to access the directory I requested it to have.

Currently the module uses the `dataDir` as the teamspeak user's home directory, with `createHome = true`, which *should* result in the user/group management script setting the ownership and permissions of that directory during activation (e.g. on boot, during a rebuild switch). However, it doesn't set ownership and permissions *recursively*, so people might run into this when migrating an existing ts3 setup. We *could* change the module to instead handle ownership & permissions through a pre-start script which does set them recursively.

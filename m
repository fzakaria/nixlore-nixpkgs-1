From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 16 Jun 2025 19:30:12 +0000
Message-ID: <262427.c2977843874@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-2977843874
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed an update that switches from the deprecated Standalone mode to their Service mode.  Recent versions had a warning saying that an upcoming release would completely remove Standalone mode.  I had originally used Standalone mode because it was easier to indicate where homebridge and such was.

The main difference from before, is that instead of 2 services, there is now just one that runs the `hb-service` command.  When `hb-service` runs, it creates child processes for `homebridge` and `homebridge-config-ui-x`.  It is able to find `homebridge-config-ui-x` just fine because `hb-service` exists in that package.  Unfortunately though, there is no way to tell `hb-service` where `homebridge` lives directly, and it only has a few ways to auto-discover it.  The main way is to ensure that the `homebridge` and `homebridge-config-ui-x` node modules are siblings in a directory structure, so I used some symlinking to achieve this effect and get `hb-service` to discover it.

The good news, is now this no longer uses a deprecated mode of running.

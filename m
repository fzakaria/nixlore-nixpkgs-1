From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 10:10:51 +0000
Message-ID: <335625.c2296200640@nixpkgs.nixlore.dev>
In-Reply-To: <335625@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#issuecomment-2296200640
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uwsm-default-id` file in config hierarchy is read by uwsm for default ID.
`UWSM_FINALIZE_VARNAMES` is used to add variable names to `uwsm finalize`, and is amended by plugins.

This leaves session-directory which can be injected via custom `XDG_CONFIG_DIRS`, and extra-init: in what context would this be executed? `ExecStartPost` of `wayland-wm@.service`? If so, it can be pre-put into a drop-in.

I'm not explicitly against having a config, but this would require reworking other things (like `uwsm-default-id`) to consolidate them into config which I would prefer not to do, at least in the near future.

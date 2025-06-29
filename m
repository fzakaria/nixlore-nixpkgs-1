From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Sun, 29 Jun 2025 17:18:33 +0000
Message-ID: <407768.c3016879753@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-3016879753
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels a bit like as if folks are talking past each other.

@TheRealGramdalf, the suggestion isn't to somehow implement bind-mounts in the `nixos/kanidm` module.
You, as an end-user wanting this, can and should use bind-mounts in your own local config along where you call and configure `services.kanidm`, not in the module itself.

This PR adds unwarranted complexity and fragileness, as you happen to acknowledge yourself in 2cb9bcf41cc83235711a5b8a3e9fd7e550436088:

> ::: {.warning}
> Please note that while it is possible to modify this option, extra care
> must be taken due to hardening options set on the primary kanidm daemon.
> If changed from the default, the folder containing the kanidm database
> must be added to `systemd.services."kanidm".serviceConfig.ReadWritePaths`
> :::

Using bind-mounts on the other hand is already possible, universal, transparent, very simple, extremely robust thanks to how systemd already adds and handles the necessary dependencies automatically in the background and unlikely to break due to some future modification made to this module or package.

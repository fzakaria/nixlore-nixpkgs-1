From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add autoRemoveOnStop option
Date: Mon, 02 Jun 2025 10:00:10 +0000
Message-ID: <387051.c2929787608@nixpkgs.nixlore.dev>
In-Reply-To: <387051@nixpkgs.nixlore.dev>
References: <387051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387051#issuecomment-2929787608
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have noticed that with `autoRemoveOnStop=false` the container still gets deleted when the systemd service stops, is this intentional?  While `--rm` is not present, there is still a `postStop` script that deletes the container: https://github.com/NixOS/nixpkgs/blob/62bdbeee5fdb5578dc2459046409fe182d58ec1e/nixos/modules/virtualisation/oci-containers.nix#L528-L532

Some containers like [AppDaemon](https://github.com/AppDaemon/appdaemon) do a lot of work on first boot to setup from config, which in my use case takes 10+ minutes each restart.

Could the `autoRemoveOnStop` option also prevent this `postStop` script being added?  Thanks!

EDIT: preStart also tries to delete the container, so would also need updating.

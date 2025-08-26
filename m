From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Tue, 26 Aug 2025 05:25:48 +0000
Message-ID: <410857.c3222670411@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-3222670411
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  For me setting systemd.services."podman-<container_name>.service".serviceConfig = { Delegate = "yes"; }; solved the issue.

Are you sure that this is the culprit?

First, Delegate=yes is already set by the module and the keys in `systemd.services` must not have a `.service`-suffix.

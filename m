From: "piwicode" <piwicode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Mon, 25 Aug 2025 19:22:02 +0000
Message-ID: <410857.c3221471100@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-3221471100
X-GitHub-Login: piwicode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem when using `podman.user`, it looks like systemd fails to detect the container startup success, and stops the container.
That looks related to https://github.com/containers/podman/discussions/20573
For me setting `systemd.services."podman-<container_name>.service".serviceConfig = { Delegate = "yes"; };` solved the issue.

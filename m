From: "enumerizor" <enumerizor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Traefik plugins do not work
Date: Sat, 15 Feb 2025 22:00:16 +0000
Message-ID: <265496.c2661121839@nixpkgs.nixlore.dev>
In-Reply-To: <265496@nixpkgs.nixlore.dev>
References: <265496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265496#issuecomment-2661121839
X-GitHub-Login: enumerizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on [this conversation](https://community.traefik.io/t/cant-use-plugins-error-mkdir-plugins-storage-permission-denied/16341/3) in the Traefik forums it seems like by default traefik will try to make /plugins-storage at the system root, and I was able to implement their solution of changing the service working directory by adding the following to my config.

`systemd.services.traefik.serviceConfig.WorkingDirectory = "/var/lib/traefik";`

Unsure if that would be desirable to upstream or not.

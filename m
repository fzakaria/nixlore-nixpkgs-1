From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless Podman container cannot resolve DNS after enabling systemd-resolved
Date: Sun, 21 Jan 2024 05:30:40 +0000
Message-ID: <282361.c1902516475@nixpkgs.nixlore.dev>
In-Reply-To: <282361@nixpkgs.nixlore.dev>
References: <282361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282361#issuecomment-1902516475
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use [my nix file](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/services/podman-gitea-govinda.nix) to create a systemd service for the container. (Or just run apache/httpd instead of copying unnecessary lines of code.)

I see [you are specifying a network](https://github.com/thefossguy/prathams-nixos/blob/97cb33eaefb4a434c94349a1cf81645cd516e89c/nixos-configuration/user-services/podman/services/podman-gitea-govinda.nix#L19) in your nix configuration however as far as I can see that network is not managed with Nix (or am I mistaken?).
My quick tests on a Nix machine with resolved yield proper DNS resolution using a podman provided RFC1918 address when run without arguments and when creating a network with default parameters (which sets the *DNSEnabled* flag to true by default, see also the above mentioned man-page, which lists this command to check: `podman network inspect -f  {{.DNSEnabled}} <name>`).

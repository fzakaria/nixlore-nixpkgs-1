From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 14:29:50 +0000
Message-ID: <284507.rc1486262906@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1485696190@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1485696190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1486262906
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix

Yes, but during the transition period we need to keep ofborg green, and possibly avoid confusing people. I suggest that we keep runtime wrappers and dynamic CDI in separate options. We reserve `enableNvidia` for the wrappers and `hardware.nvidia-container-toolkit.enable` for dynamic CDI. We don't introduce links between `enableNvidia` and `hardware.nvidia-container-toolkit.enable`. When the time comes, we declare `enableNvidia` as removed, and mention `hardware.nvidia-container-toolkit.enable` in the message

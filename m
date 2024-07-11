From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Thu, 11 Jul 2024 15:34:50 +0000
Message-ID: <321935.c2223262931@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2223262931
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering we also do bind-mount /nix/var/nix/profiles/system into the container in both places, extending systemd to look there is probably fine (?)

@flokli fwiw while this will work in my case (I don't do bind mounts, each container has its own store), I don't think this would work for the bind-mount case since systemd will look from the outside what systemd is in the container directory at a very early stage (see link I posted above), i.e. without bind-mounts in place.

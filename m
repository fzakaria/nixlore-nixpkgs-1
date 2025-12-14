From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 14 Dec 2025 03:23:17 +0000
Message-ID: <385143.c3650140535@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-3650140535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the point of NixOS compared to eg. Ansible on Fedora, if not the ability to mix packages at different versions?

The NixOS configuration is predictable and (ideally) fully declarative. Ansible depends on the state of the system before running it and the before state completely influences the outcome state. Running the same Ansible playbook on totally different hosts will result in totally different outputs system wise. Applying the same NixOS configuration to different systems ideally results in identically systems. Mixing different versions on NixOS is always a concise choice and not the outcome of mixing state accumulated over time.

And one other big point is, that you get a module which is known to be working with the shipped package without having to adjust multiple config files all over the place and having to configure all kinds of things over and over for every host and every user out there. You basically shift from "I build up a service and all its direct dependencies" to "I want to consume a service".

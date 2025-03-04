From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/direwolf
Date: Tue, 04 Mar 2025 13:35:54 +0000
Message-ID: <386286.c2697609823@nixpkgs.nixlore.dev>
In-Reply-To: <386286@nixpkgs.nixlore.dev>
References: <386286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386286#issuecomment-2697609823
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure how this would work. Sound devices are managed by the user session, at least when using PulseAudio in its default configuration. In order to access those devices, the direwolf service would probably need to be a systemd user service, i.e. tied to the graphical login session. But there are so many different ways someone may want to run direwolf depending on if they're using it as a packet client versus for a dedicated appliance like a BBS or digipeater. In the latter case they might want a system-wide audio backend and system-wide direwolf service.  On the other hand, it's fairly trivial to declare your own systemd units in your nix config to run services like this - that's what I do with rigctld for example.

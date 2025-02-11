From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: don't add hostname / FQDN entries to `/etc/hosts`
Date: Tue, 11 Feb 2025 16:01:12 +0000
Message-ID: <380987.c2651260731@nixpkgs.nixlore.dev>
In-Reply-To: <380987@nixpkgs.nixlore.dev>
References: <380987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380987#issuecomment-2651260731
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm increasingly convinced that adding `networking.primaryIP{,v6}Address` options to the main networking module, and generating `hosts` entries based on that and the `hostName` + `domain` settings, is a good quality of life improvement.

But that seems separate from what this PR is trying to do, and can easily be achieved by just setting `networking.hosts = { ... }` manually for now.

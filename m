From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Sun, 15 Feb 2026 23:19:13 +0000
Message-ID: <398523.c3905407650@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3905407650
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the issue by creating a non-active mount unit (either by a failing mount unit associated with an automount unit, or just a normal mount unit that is failing or manually stopped). Fix is here: https://github.com/NixOS/nixpkgs/pull/490859

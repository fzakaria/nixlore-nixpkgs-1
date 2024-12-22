From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: fix extraArgs shell expansion
Date: Sun, 22 Dec 2024 20:54:16 +0000
Message-ID: <332319.c2558596056@nixpkgs.nixlore.dev>
In-Reply-To: <332319@nixpkgs.nixlore.dev>
References: <332319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332319#issuecomment-2558596056
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I was not asking how to fix my setup (thanks though) - I was asking if I *dont* fix my setup will the thing just work, silently ignoring my incorrect config, or will it produce an explicit failure.

If someone had their exclude lists set with the `extraCreateArgs` and after this their now-incorrect args are ignored - this could be really bad, as their automated backup job will now pollute their repo with all sorts of garbage they wanted excluded, maybe not garbage but just a lot of gigabytes wasted, that was my concern.

Ideally for someone like me or that hypothetical person, after updating nixpkgs our config should fail to rebuild somehow, at least the service startup should fail (well it is part of the rebuild too).
If it just produces some error logs somewhere in systemd and continues *without* our args this could be bad, as I described above.

And my bash understanding is not enough to measure at a glance if my concern is valid or not :upside_down_face:

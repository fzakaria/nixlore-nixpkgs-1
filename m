From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Tue, 13 Aug 2024 05:33:48 +0000
Message-ID: <276106.c2285372671@nixpkgs.nixlore.dev>
In-Reply-To: <276106@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#issuecomment-2285372671
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change lays a trap for users migrating their configurations.

It's easy not to notice that when `security.pam.u2f.authFile` changes to `security.pam.u2f.settings.authfile`, the capital F lowers its case.

NixOS will silently ignore this configuration error. However, the next time the user attempts to log in, they will find that they can't use U2F.

I would suggest adding an error case specific to `settings.authFile` and/or validating the pam-u2f freeform configuration.

cc @9ary @NixOS/nixos-release-managers

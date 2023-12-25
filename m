From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Mon, 25 Dec 2023 23:11:04 +0000
Message-ID: <271067.c1869147054@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1869147054
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably not a huge issue in the end, but maybe we should at least mention this in the release notes?

@r-vdp I added a release note. Hope that describes the issue clearly enough.

> Does this PR support the case when systemd-tmpfiles creates files in a filesystem location, which must be mounted first?

@AleXoundOS If I understand this correctly, this is indeed a limitation of the previous system because the upstream systemd-tmpfiles unit is configured to run after local-fs.target but this is not respected right now. With the changes I propose, you can indeed order this correctly but you'd need to add the dependency to local-fs.target as described in the docs. I'd be happy to review a PR if you're interested in doing this.

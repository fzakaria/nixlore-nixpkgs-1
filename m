From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 19:56:10 +0000
Message-ID: <353880.c2458039853@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458039853
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> letting maintenance of them falling to the people wanting to do the work

In an ideal world, that’d be how it works. In practice, however, any package unavoidably places burdens upon the Nixpkgs maintainers:

1. When a breaking change is made – say, a Nixpkgs interface needs changing, or a commonly‐used library is updated to an incompatible version or removed – the burden often falls on the person making the change to ensure that downstream packages continue working and fix them if necessary. (This also results in the phenomenon of packages that are effectively unmaintained and perhaps unused but are kept going by uninterested maintainers who are effectively obligated to tend to them as part of tree‐wide changes like Nixpkgs interface improvements or compiler upgrades. I’m not saying that’s what’s happening here, of course, but I think it’s helpful behind‐the-scenes perspective to counter the impression that packages don’t place any burden on anyone but their direct maintainers, and that packages just keep working without having work put into them.)

2. Users who have problems with packages will report problems to Nixpkgs support channels and GitHub issues and this often results in unrelated maintainers having to triage the problem to the package maintainers.

The benefit of a third‐party repository is that it’s clear where responsibility for dealing with upstream Nixpkgs changes lies and it’s clear where users should go for support, and it avoids giving the impression that we as a project can support Qt 4 software and might accept more of it, when we decided explicitly to remove it and everything using it after it had been end‐of‐life for seven years. In general, we are pretty permissive about our package inclusion standards, but we already don’t have enough resources to adequately maintain the package set we have, and we have to draw a line somewhere; packages that rely on end‐of‐life versions of libraries that are subject to severe known security vulnerabilities and have no clear path away from that state are one of the lines we draw. When that overlaps with software that is important and useful, distributing the effort and making it clear what’s official is the recourse we have. The usual disadvantages of moving things out‐of‐tree like losing automatic cached binary builds don’t apply here, since we don’t build non‐free and insecure packages anyway.

That said, I’d certainly like to hear about the headless variant, since if it would be possible to keep the CLI tools in‐tree and only the things that actually depend on Qt 4 need moving out that would be better all around.

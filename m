From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich upgrades might fail because of pgvectors indices
Date: Fri, 03 Jan 2025 15:38:59 +0000
Message-ID: <367967.c2569430051@nixpkgs.nixlore.dev>
In-Reply-To: <367967@nixpkgs.nixlore.dev>
References: <367967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367967#issuecomment-2569430051
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I’m not completely sure whether this bug is more or less the issue of Immich or of NixOS.

Reporting this bug to Immich itself feels wrong to me as NixOS seems to deploy Immich in a "unsupported" way (the [Immich docs](https://immich.app/docs/install/requirements) make it clear that they see Docker Compose as a hard requirement, while NixOS runs Immich outside of Docker). I have searched for this bug on Immich’s issues at time of writing & have not found any, despite that this Immich version I deployed was not relatively new.

Also, neither Immich’s docs nor bug reports have given me the solution, but the documentation of a library/framework Immich uses itself. I cannot pinpoint it due to the lack of time, but I assume that given the lack of reports from users using Immich’s Docker image and the lack of instructions in the release notes from Immich, that the official Docker Compose deployment is managing the state of its database (plugins) correctly. And that this part is missing from the deployment in NixOS. So in case my assumption is right, IMO this is something which has to be fixed in NixOS as the Immich devs would probably just say "use the official Docker Compose, it’s fixed there".

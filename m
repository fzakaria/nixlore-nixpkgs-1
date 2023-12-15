From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 17:09:43 +0000
Message-ID: <272380.c1858210394@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858210394
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz I can alternatively forbid specifying redirects in the lockfile, simply always replacing them with the hash of the file to be redirected to. That will duplicate some stuff, but it should be enough to stop malicious edits. I guess maven-metadata.xml (it's used for stuff like snapshots or latest.integration) will stay susceptible to edits, and I'm not sure if it can be used for injecting code. If this is a big concern, I guess I could autogenerate maven-metadata.xml for all deps, though I'd really rather not.

Actually I can record the *necessity* of maven-metadata and then autogenerate it where needed, that should be easier to manage

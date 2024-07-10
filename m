From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice: typo fixes, remove top level `with lib;`
Date: Wed, 10 Jul 2024 08:57:49 +0000
Message-ID: <326047.c2219946071@nixpkgs.nixlore.dev>
In-Reply-To: <326047@nixpkgs.nixlore.dev>
References: <326047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326047#issuecomment-2219946071
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/208242. `with` has some surprising behaviour, and makes static scope‐checking impossible; `let var = 123; in vra` gives an error, but `let var = 123; in with …; vra` can’t.

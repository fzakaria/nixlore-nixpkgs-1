From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Wed, 28 May 2025 13:41:28 +0000
Message-ID: <411409.c2916409610@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-2916409610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the owners mechanism, I would also like to rewrite the labeler action with it in Nix. This suffers from a similar problem: Those paths in the yaml file are not checked for existance, so if stuff is moved around, nobody notices, but labels go missing. Also the logic for the labeler action doesn't allow things like #404408.

This needs the same concept of virtual files, because labels should be added for a topic when related files are *removed*, too.

Additionally, this would help my overall goal of decoupling CI from GHA as much as possible. If we can determine owners and labels in Nix code, then we just need "glue" to pass the results on to GHA. But we could instead also use a different forge, with different glue. Theoretically.

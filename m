From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Fri, 26 Jul 2024 04:35:45 +0000
Message-ID: <328272.c2251958597@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2251958597
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, is there a reason why we're not writing straight into the generated files from the code?

Historical reasons mostly, it would offer some useful flexibility if not for the new side effect of producing a file for the bioc version. This new file is particularly awkward if someone wanted to maintain multiple sets. What do you think about moving the `biocVersion` into the JSON package file at the top level and shifting the current tree to a key like `pkgs`?

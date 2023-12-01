From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 01 Dec 2023 01:12:48 +0000
Message-ID: <269356.c1835242319@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1835242319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh there is something else to consider here: ofborg also fails if the evaluation outputs anything on stderr (aka `builtins.trace`). This is generally a good thing, since it prevents Nixpkgs from using deprecated functions (that use e.g. `lib.warn`).

We should have the same behavior with the new CI check introduced here.

Edit: Changing the title to something a bit more descriptive, feel free to adjust

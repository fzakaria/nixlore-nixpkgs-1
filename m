From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: don't evaluate packages marked as broken
Date: Thu, 22 May 2025 20:04:26 +0000
Message-ID: <409867.c2902418836@nixpkgs.nixlore.dev>
In-Reply-To: <409867@nixpkgs.nixlore.dev>
References: <409867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409867#issuecomment-2902418836
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval / Summary — Package: added 0, removed 3726, changed 0, Rebuild: linux 0, darwin 0

Did a couple of random checks: Packages marked as "removed" here are indeed broken (on at least on eval system). I cross-checked an unfree package, which did not appear in the "removed" list.

So this seems to do exactly what we want: If somebody marks a broken package as "not broken anymore", then this will appear as an "added" package - and thus cause rebuilds.

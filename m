From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 18:26:29 +0000
Message-ID: <344251.c2372006204@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2372006204
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just think doing it at evaluation time has some potential problems and would be really easy to miss.

Is there a better place to warn? Eval time is where a deprecation warning would usually go, and I figured this was similar in spirit.

I think warning at build time would not help because (hopefully) the build is usually cached, and unless `--print-build-logs` is used most build output is hidden anyway.

Doing it at runtime seems like it'd be more effort, and depending on the implementation could also be either too obnoxious or too easily missed.

Showing a dialogue at runtime when the app exits non-zero is probably the ideal, but also the highest effort? Unless there's an existing wrapper we could reference.

Doing nothing is also an option, but IMO is the worst of a bad bunch :cold_sweat:

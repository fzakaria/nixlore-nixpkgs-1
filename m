From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 21:21:18 +0000
Message-ID: <331150.c2332649537@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332649537
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the real solution is just not splitting the build/publish into two separate steps inside `buildDotnetModule`, we really could just do `publish` (without --no-build) and just not do `build`.

I know this is how the nexusmods team recommend building their app, but I assumed nixpkgs has (or had?) a good reason for doing it in two discrete steps.

> I've worked around it [using `-p` flags]

I assume this is only useful when packaging avalonia from src, not a package that gets it from nuget?

> A more supported workaround would be to simply inject an `.targets` file to the projects that use older avalonia to replace the `InjectAvaloniaXamlOutput` target with updated code.

Can nexusmods-app modify the targets of its dependencies? I.e. can we replace avalonia's `InjectAvaloniaXamlOutput` target by adding a file to nexusmods-app's src, e.g. in the patches or checkout phases?

This _sounds like_ something we could do in this PR, but (unlike simply dropping `--no-build`) not something I'd be confident to do myself.

---

Also, if https://github.com/AvaloniaUI/Avalonia/pull/16835 is backported to 11.1, will running `fetch-deps` again pick up the backported version, or would that require nexusmods-app bumping its dependencies? Or I guess, us patching their dependency lockfiles?

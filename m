From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yeoman doesn't work
Date: Fri, 14 Mar 2025 23:43:05 +0000
Message-ID: <367282.c2726013398@nixpkgs.nixlore.dev>
In-Reply-To: <367282@nixpkgs.nixlore.dev>
References: <367282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367282#issuecomment-2726013398
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research. And it seems as if yeoman/yeoman-api#7 is the upstream issue, and it is fixed there. Our problem is that we still rely on a lockfile of the yeoman CLI that does not have the fix.

Is there a way in `buildNpmPackage` to replace the lockfile?

Because, I can easily replace the `src` with a `yeaoman/yo` clone locally, checkout `main`s `HEAD`, run `npm update`, bump the deps hash in my nixpkgs clone and the resulting `yo` will work (`--help` does at least).

I'd be really glad if we got this working, as I want to set up some scaffolds and I'd prefer not to use cookie cutter…

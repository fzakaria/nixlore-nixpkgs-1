From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cargo: Add cargo-wrapper for adding cargo subcommands to Cargo's environment
Date: Tue, 24 Jun 2025 20:09:05 +0000
Message-ID: <419668.c3001726048@nixpkgs.nixlore.dev>
In-Reply-To: <419668@nixpkgs.nixlore.dev>
References: <419668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419668#issuecomment-3001726048
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mainly think it is a bad idea to even have the cargo subcommands as individual packages in the first place because many of them just don't work on their own. So either they need to be wrapped in their own wrappers with cargo and such on PATH, or they should only be exposed with something like this in my opinion.

What happens:

1. Oh I want to use `cargo-fuzz`
2. Run `$ , cargo-fuzz`
3. It doesn't work

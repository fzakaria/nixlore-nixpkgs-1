From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: change dropPrivileges default to false
Date: Sun, 07 Jul 2024 22:55:50 +0000
Message-ID: <308703.c2212604562@nixpkgs.nixlore.dev>
In-Reply-To: <308703@nixpkgs.nixlore.dev>
References: <308703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308703#issuecomment-2212604562
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cottand ah, I had no idea upstream guidance was to drop privileges for server instances. I truly have no other interest here other than to make it less frustrating for operators so I'm not overly-partial to either option, just whichever is best for everyone.

I'd also agree that more-secure-by-default is probably the better option. How about if we add an assertion and warning if _both_ `dropPrivileges` **and** `enableDocker` are set? (or, possibly, if `client.enabled` is set?) It's a fairly benign change that won't force a correct configuration by construction but would point a user in the right direction.

I'm not 100% sure about what the right predicate logic for an assertion and warning might be. Possibly:

- If `enableDocker` **and** `dropPrivileges` are true, maybe we hard-fail? As my previous comment mentioned, nomad has a hardcoded Docker driver failure if EUID=0, so it's going to fail anyway.
- If `client.enabled=true` **and** `dropPrivileges`, maybe we just issue a warning given upstream's guidance about client operation. The nomad module adheres to the `settings` as attribute set pattern so we can reliably read out attributes from there.

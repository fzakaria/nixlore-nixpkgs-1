From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 05 Mar 2025 02:27:12 +0000
Message-ID: <387072.c2699590131@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2699590131
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concretely: I think we should: 
- write a style guide section for derivations outlining: 
  - the usual order derivations are in
  - usage of env
  - use of hash in place of sha256
  - HOWEVER, these should be clearly written as nonblocking until we can automatically check them with a short feedback cycle
- write a style guide section for nix in general that at the very least documents that `with` is not recommended

I don't think that we should make a lot of this blocking until we have a linter to do it and a code migration of the rest of the codebase. Otherwise people will copy paste old code and we will waste their time. Initially we just have to start by describing the best practices.

The smallest technical improvement we can make is integrating nixpkgs-hammering with *one* check enabled that is clear and uncontroversial. It is a linter, we have it, so we should deploy it in fixing at least one problem. With more experience we can try fixing more problems with it. For the nicest UX it should emit SARIF to generate in-product warnings on GitHub.

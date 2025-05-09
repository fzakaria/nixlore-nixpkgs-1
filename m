From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Fri, 09 May 2025 09:41:12 +0000
Message-ID: <401751.c2865881958@nixpkgs.nixlore.dev>
In-Reply-To: <401751@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#issuecomment-2865881958
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea of this PR is to have a base operating system which can be used for different approaches. For example a more minimal nixos as in server-optimized-nixos or as a base platform for modular services.

Currently all nixos modules are automatically imported and we cannot change the default nixosSystem entry point to change that behavior without breaking it for all users. So our approach is to add a new entrypoint which can be used to build a bootable system. For now the list is big and arbitrary but with the changes made here, there is code and infrastructure so people can start asynchronously working on splitting up these modules. For example the pam module, which is uses a lot of other modules, instead of just declaring options and the users would use those options in return.

A next step would be, to track dependencies between modules with imports inside the modules, so we can show those dependencies explicitly. Hunting down these dependencies would also be easier with the new entrypoint.

All in all it's an iterative approach toward a modular services, but the goal here is to reuse as much of the current services we have already in nixos. This is the first minimal change, since minimal changes are easier to review :)

next steps would be something like:
- explicitly declare inter module dependencies with explicit imports
- add tests that all modules actually declare all their required imports
- refactor some modules to be more minimal and reduce the dependency list

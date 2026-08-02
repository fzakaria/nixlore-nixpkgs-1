From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sun, 02 Aug 2026 18:39:08 +0000
Message-ID: <339195.c5159786672@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-5159786672
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's not the case: e.g. a refresh of the collation version will require a REINDEX if the locale had some incompatible changes on the respective glibc upgrade. Doesn't happen often, but a REINDEX is incredibly expensive.

I should've have clarified more what I meant. I don't consider this to be a setting, it's a action that requires special-case handling through a `REFRESH` sub-command. It offers no way to define an explicit collation version, and it wouldn't be supported by the hypothetical `settings` option I was imagining.

> Even your example, LC_COLLATE can't be changed at all. And that's the problem: NixOS has no primitives to deal with cases like this.

> After having fought convergent configuration (and that's literally what you're suggesting) once too often, my experience is that convergent configuration always sounds nice on paper, but once you end up with a half-broken state to clean up, I've regretted it anyways every single time.

I think you misunderstand what I'm arguing for. I don't care about convergent configuration for database settings. The only reason I brought it up is because you mentioned how the option added in this PR would act like a tombstone, and I was thinking of possible ways we can address settings that can be changed after db creation. I specifically mentioned if we wanted to support convergent configuration (through a `settings` option), it should be done in a separate PR.

My point is that `LC_COLLATE` & `LC_CTYPE` are options that can only be set on the initial db creation, and if we don't provide a way set those in `ensureDatabases`, it makes sharing a generic matrix-synapse config more annoying than it needs to be. It forces an extra manual setup step, when most setup in NixOS can be encoded directly in the module (unless you bypass `ensureDatabases` and define a custom pre-init script).

I think that the way this would simplify matrix-synapse setup would outweigh the potential confusion it could cause.

> What you call "extreme fundamentalism" is actually experience of accepting solutions like that in the past & suffering from the consequences such as fixing a ton of modules on short notice before 23.11.

I understand if you don't think it's worth the maintanence cost, but I want to be clear that the scope of this change is much narrower then the issues you mentioned that were a problem in the past. This would only apply to the specific db being created (not a shared template or permissions for the associated user), and it wouldn't affect databases that already exist.

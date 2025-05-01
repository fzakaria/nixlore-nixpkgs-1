From: "ofluffydev" <ofluffydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 09:38:04 +0000
Message-ID: <403246.c2844546612@nixpkgs.nixlore.dev>
In-Reply-To: <403246@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246#issuecomment-2844546612
X-GitHub-Login: ofluffydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ also what's up with the failing check that GitHub is giving, I don't
understand it.

On Thu, May 1, 2025, 4:37 AM Kaden Frisk ***@***.***> wrote:

> So you don't want to add this but suggested things still? that's actually
> nice. I have a few questions if you don't mind:
>
> Does the gitea fetch work with codeberg? That's the only reason I was
> hesitant to try it.
>
> What do I do when there's packages that don't really need more
> maintenance? In this case it's really too simple, and the rust version is
> kept up to date by the default.nix options right? I know this probably
> wouldn't be a real time to worry about that, but I can think of some cases
> I might want to add something that doesn't need frequent changes.
>
> For things I want people to be able to just add to their config (no manual
> building and git cloning), how else can I do that?
>
> and yes, I'm wanting to contribute on both existing issues/packages and
> projects I'm working on that I plan to push past that "easily-abandoned
> hobby project threshold." What would you consider as meeting that
> requirement?
>
> Sorry about the oddly old hello world git repo, it's from months ago when
> I was trying to build my own package manager, and thank you for taking the
> time to do all this despite me barely knowing where this could've gone or
> how to do it.
>
> On Thu, May 1, 2025, 4:15 AM Grimmauld ***@***.***> wrote:
>
>> ***@***.**** commented on this pull request.
>>
>> These hello packages are typically used more for testing than to learn
>> packaging.
>>
>> See also:
>> https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3Anixos%2Ftests+pkgs.hello&type=code
>>
>> These are used to make sure the tooling for a language is working, or to
>> make sure nix itself is working. They often serve as an input for tests
>> that need to call just some random binary with predicable stdout.
>>
>> Currently, this PR does not have any motivation for this package
>> addition. There is no added tests that'd make rust more reliable.
>> Therefore, i don't think this is actually a necessary addition.
>>
>> Also, please read CONTRIBUTING.md and the readme in pkgs/ more
>> carefully. There are various things in this small PR that are not/no longer
>> accepted in nixpkgs.
>>
>> I am also NOT keen on the idea of adding more questionable
>> easily-abandoned hobby projects to nixpkgs. You can package your project
>> yourself, e.g. using flakes - but putting it in nixpkgs needs to meet the
>> minimum requirements of quality assurance, i honestly can't see that here.
>>
>> If you do want to contribute, i am sure there is things you can work on.
>> But i don't think this is it.
>> ------------------------------
>>
>> In pkgs/top-level/all-packages.nix
>> <https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070016941>:
>>
>> > +  rustHelloWorld = callPackage ../tools/misc/rust-hello-world { };
>> +
>>
>> new packages belong in pkgs/by-name
>> ------------------------------
>>
>> In pkgs/tools/misc/rust-hello-world/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070017157>:
>>
>> > +  version = "0.1.0";
>> +
>> +  src = fetchgit {
>> +    url = "https://codeberg.org/Hypernova/rust-hello-world.git";
>> +    rev = "d16d8c4eb24d6fb396973706e2bda0e7251debad";
>> +    hash = "sha256-QRlPCqqvr3rsoBeUmJ+9Jwbo4lzKR9NbleEgMniXpVs=";
>> +  };
>> +
>> +  useFetchCargoVendor = true;
>> +  cargoHash = "sha256-85vDANDbjgG15DVnZI6kGfl30FWLruo7r/a4maO4ZFY=";
>> +
>> +  meta = with lib; {
>> +    description = "A minimal Rust hello world binary";
>> +    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
>> +    license = licenses.mit;
>> +    maintainers = with maintainers; [];
>>
>> can we not add unmaintained packages?
>> ------------------------------
>>
>> In pkgs/tools/misc/rust-hello-world/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070018722>:
>>
>> > @@ -0,0 +1,23 @@
>> +{ lib, rustPlatform, fetchgit }:
>> +
>> +rustPlatform.buildRustPackage rec {
>> +  pname = "rustHelloWorld";
>> +  version = "0.1.0";
>> +
>> +  src = fetchgit {
>> +    url = "https://codeberg.org/Hypernova/rust-hello-world.git";
>> +    rev = "d16d8c4eb24d6fb396973706e2bda0e7251debad";
>>
>> Tags are preferred if available. But upstream does not have tags, so
>> eh....
>> ------------------------------
>>
>> In pkgs/tools/misc/rust-hello-world/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070020726>:
>>
>> > +  meta = with lib; {
>> +    description = "A minimal Rust hello world binary";
>> +    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
>> +    license = licenses.mit;
>> +    maintainers = with maintainers; [];
>> +    mainProgram = "rust-hello-world";
>> +  };
>>
>> ⬇️ Suggested change
>>
>> -  meta = with lib; {
>> -    description = "A minimal Rust hello world binary";
>> -    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
>> -    license = licenses.mit;
>> -    maintainers = with maintainers; [];
>> -    mainProgram = "rust-hello-world";
>> -  };
>> +  meta = {
>> +    description = "A minimal Rust hello world binary";
>> +    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
>> +    license = lib.licenses.mit;
>> +    maintainers = with lib.maintainers; [];
>> +    mainProgram = "rust-hello-world";
>> +  };
>>
>> We deprecated the with lib; a while ago because it allegedly slows down
>> eval and certainly can cause weird effects with scope collisions.
>> ------------------------------
>>
>> In pkgs/tools/misc/rust-hello-world/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/403246#discussion_r2070023768>:
>>
>> > @@ -0,0 +1,23 @@
>> +{ lib, rustPlatform, fetchgit }:
>> +
>> +rustPlatform.buildRustPackage rec {
>> +  pname = "rustHelloWorld";
>> +  version = "0.1.0";
>> +
>> +  src = fetchgit {
>>
>> fetchFromGitea is preferred over just a regular fetchGit. git forge
>> specific fetchers will fetch tarballs, which is faster and less strain on
>> infra, both for codeberg and nix.
>>
>> —
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/403246#pullrequestreview-2809402105>,
>> or unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AQNSIOLHDIU5TZ7DI5OKFF324HQ3VAVCNFSM6AAAAAB4HPEL4SVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDQMBZGQYDEMJQGU>
>> .
>> You are receiving this because you authored the thread.Message ID:
>> ***@***.***>
>>
>

From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 18:16:28 +0000
Message-ID: <301472.c2037883458@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2037883458
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like you're recreating the traditional FHS problem of having only a single instance of a program, which has to satisfy all possible requirements simultaneously.

The module is not necessarily a NixOS module. When it's a flake part or devenv module, the option could be a per project package, for example, [languages.python.package](https://devenv.sh/reference/options/#languagespythonpackage). In that case, it's not a single instance of a program.




> If you're sure that's what you want, you could improve the `programs.java` module to support all those requirements. Centralizing that makes sense because the requirements may interact. It also makes your improvements available to others, and invites others to share theirs, so you can make use of them too.

The build options are already available in `pkgs.jdk` as `override` arguments. Ideally `programs.java` should only include the runtime options of the program, not the build options.



> you will have to figure out the numbers for your configuration somehow.

What does "have to" mean?

1. This PR does not enforce the order number
2. @roberth's proposal to enforce the order number does not help the typical use case, where the `apply` function is assumed commutative.

The `doCheck` vs `dontCheck` is a good example where overrides are assumed to be commutative, but not actually 100% commutative, which is unfortunate. However, how would an enforced order number mitigate the unfortune? If we enforce the order number, what is the best practice to determine the order number?

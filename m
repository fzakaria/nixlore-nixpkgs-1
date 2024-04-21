From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: add arbitrary labels to options (`meta`/`labels`?)
Date: Sun, 21 Apr 2024 13:41:27 +0000
Message-ID: <305741.c2068048484@nixpkgs.nixlore.dev>
In-Reply-To: <305741@nixpkgs.nixlore.dev>
References: <305741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305741#issuecomment-2068048484
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A concern may be that this attribute can't be checked. This could be solved by adding a new option constructor function, so that e.g. NixOS can have its own `mkOption` with opinionated checks instead of the more general one. That would raise the question whether the general `mkOption` should have a separate name.
Alternatively, we could have a checking function as an argument in `evalModules`, and implicitly pass that to submodules as well. This would make submodules that embed other applications responsible for unsetting/resetting the check.

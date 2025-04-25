From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages: `override` is not supported
Date: Fri, 25 Apr 2025 18:14:06 +0000
Message-ID: <401819.c2831101813@nixpkgs.nixlore.dev>
In-Reply-To: <401819@nixpkgs.nixlore.dev>
References: <401819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401819#issuecomment-2831101813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, I was able to create my custom extensions as a separate derivation and pass them to `postgresql.withPackages (_: [ custom ])` directly without a problem.

What would be the advantage of supporting `override` on the package set here?

I guess the two tools `postgresqlBuildExtension` and `postgresqlTestExtension` would be available. Which would make them a public interface, and thus we couldn't iterate on them as easily anymore. Also, when they are not available, there is a little bit more incentive to upstream extension additions.

IIUC, the other package sets mostly need this to provide the correct dependencies from the same package set. We don't have any of that, yet. Anything else, that I am missing?

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: add readme with eol-policy
Date: Sun, 09 Jun 2024 12:12:17 +0000
Message-ID: <317281.rc1632253914@nixpkgs.nixlore.dev>
In-Reply-To: <317281.rc1632229882@nixpkgs.nixlore.dev>
References: <317281@nixpkgs.nixlore.dev> <317281.rc1632229882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317281#discussion_r1632253914
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/README.md b/pkgs/servers/sql/postgresql/README.md
> @@ -0,0 +1,22 @@
> [...]
> +- Each major version is supported for 5 years.
> +- Every three months there will be a new minor release, containing bug and security fixes.
> +- For criticial/security fixes there could be more minor releases inbetween. This happens *very* infrequently.
> +- After five years, a final minor version is released. This usually happens in early November.
> +- After that a version is considered end-of-life (EOL).
> +- Around February each year is the first time an EOL-release will not have received regular updates anymore.
> +
> +Technically, we'd not want to have EOL'ed packages in a stable NixOS release, which is to be supported until one month after the previous release. Thus, with NixOS' release schedule in May and November, the oldest PostgreSQL version in nixpkgs would have to be supported until December. It could be argued that a soon-to-be-EOL-ed version should thus be removed in May for the .05 release already.

> I define "trivially" as "patch applies without conflicts" here and <=5 patches to apply. Everything else seems a little too error-prone to me then. WDYT?

I wouldn't even define it. Trivially will be subjective and that's fine. If whoever deals with it can't be confident to fix the problem easily, the package should be marked insecure.

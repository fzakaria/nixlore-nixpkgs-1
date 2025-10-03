From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: Wrong flag used for admin-cli (Unknown command: "cli")
Date: Fri, 03 Oct 2025 12:16:16 +0000
Message-ID: <400512.c3365464580@nixpkgs.nixlore.dev>
In-Reply-To: <400512@nixpkgs.nixlore.dev>
References: <400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400512#issuecomment-3365464580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/448221 fixes the issue `Unknown command: "cli"` but I assume we can do better by wrapping the immich-admin command with the correct environment variables in the NixOS module. PRs are welcome.

Anyway, this is what `${pkgs.immich}/bin/immich-admin` now prints:
```
Usage: main [options] [command]

Options:
  -h, --help              display help for command

Commands:
  reset-admin-password    Reset the admin password
  enable-password-login   Enable password login
  disable-password-login  Disable password login
  enable-oauth-login      Enable OAuth login
  disable-oauth-login     Disable OAuth login
  list-users              List Immich users
  version                 Print Immich version
  grant-admin             Grant admin privileges to a user (by email)
  revoke-admin            Revoke admin privileges from a user (by email)
  change-media-location   Change database file paths to align with a new media location
  help [command]          display help for command
```
It seems like most of these should be configured in `services.immich.settings` instead.

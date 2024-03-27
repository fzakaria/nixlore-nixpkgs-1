From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: add multi-master-check and zonefiles-write options
Date: Wed, 27 Mar 2024 12:01:13 +0000
Message-ID: <290510.c2022599953@nixpkgs.nixlore.dev>
In-Reply-To: <290510@nixpkgs.nixlore.dev>
References: <290510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290510#issuecomment-2022599953
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this addition. I just randomly came across your PR, please feel free to ping me the next time so this does not sit around so long.

Regarding `zonefiles-write`, from the documentation:

> Write changed secondary zones to their zonefile every N seconds. If the zone (pattern) configuration has "" zonefile, it is not written. Zones that have received zone transfer updates are written to their zonefile. **Default is 0 (disabled) when there is a database, and 3600 (1 hour) when database is ""**. The database also commits zone transfer contents. You can configure it away from the default by putting the config statement for zone-files-write: after the database: statement in the config file.

The database is always set to `database: "${stateDir}/var/nsd.db"` so 0 should be the default.

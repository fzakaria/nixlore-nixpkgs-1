From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.8.2 -> 5.9.4
Date: Fri, 11 Dec 2026 04:51:35 +0000
Message-ID: <599951.c7610250390@nixpkgs.nixlore.dev>
In-Reply-To: <599951@nixpkgs.nixlore.dev>
References: <599951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599951#issuecomment-7610250390
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security vulnerabilities have been backported to 5.8.5 (see https://github.com/pallets-eco/flask-security/blob/main/CHANGES.rst):
GHSA-9cff-vx96-fwpv (5.9.4 and 5.8.5)
GHSA-ccgp-pv8r-95wm (5.9.1 and 5.8.3)
GHSA-f66q-9rf6-8795 (5.9.0 and 5.8.2)

You are right about bleach, but the highest CVE for bleach is a MEDIUM with 6.9. 
I'm afraid, pgadmin wont update to the breaking change version 5.9.x for a while (see https://github.com/pgadmin-org/pgadmin4/pull/10946#issuecomment-7591790139) 

If you really feel that strong about bleach, I would be ok to with marking it insecure. This way pgadmin at least wont break

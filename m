From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Sat, 04 Jan 2025 17:32:59 +0000
Message-ID: <341421.c2571363308@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2571363308
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this broke https://www.postgresql.org/docs/current/view-pg-config.html

Yes, we broke this intentionally.

Otherwise it's impossible to keep the default output free from references to the dev output - and thus a huge closure size.

Instead of returning useless nuked references in that view, we opted to just strip its entire contents away.

What's your use-case for the pg_config view / function?

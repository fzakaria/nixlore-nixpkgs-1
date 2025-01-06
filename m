From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lomiri.lomiri-schemas: 0.1.5 -> 0.1.6
Date: Mon, 06 Jan 2025 20:13:06 +0000
Message-ID: <370966.c2573843834@nixpkgs.nixlore.dev>
In-Reply-To: <370966@nixpkgs.nixlore.dev>
References: <370966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370966#issuecomment-2573843834
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> (process:2478): GLib-GIO-CRITICAL **: 17:12:27.637: Error while sending AddMatch() message: The connection is closed
> 
> ** (process:2478): WARNING **: 17:12:27.638: bus_watch_namespace: error calling org.freedesktop.DBus.ListNames: The connection is closed
> ```

… seems to be more evidence towards https://github.com/NixOS/nixpkgs/pull/369525#issuecomment-2567029178

> […] assuming this is maybe an issue with DBus getting spun up & shut down by multiple tests with unfortunate timing […]

Still dunno how reproducible this failure is for you, but I'll add a commit which should *hopefully* work around this. Please retry building the package afew times once it's pushed, to make sure the issue is gone for you.

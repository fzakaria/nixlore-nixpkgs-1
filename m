From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for running a Synapse server are wrong
Date: Fri, 02 Feb 2024 12:41:40 +0000
Message-ID: <285688.c1923728477@nixpkgs.nixlore.dev>
In-Reply-To: <285688@nixpkgs.nixlore.dev>
References: <285688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285688#issuecomment-1923728477
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder, the synapse module used to have a way to automatically provision a postgres database: I had to patch it out in https://github.com/NixOS/nixpkgs/pull/80447 though because upstream mandated some configuration changes to the postgres database that were non-trivial to converge to. Because of that I have reservations about anything that does a setup automatically inside the module in an ad-hoc manner.

> Also it would very likely not work for remote postgreses and building more logic around remote/local postgres is also not great.

What I'd suggest (and @RaitoBezarius probably has in mind as well) is adding some kind of `$PSQL -c 'create database foo;'` to a systemd unit (or prestart hook) _in the docs_. Perhaps with a note on how `$PSQL` should look like when connecting to a remote database.

It should also be noted that synapse - as every other module in NixOS as well - has very rudimentary support for provisioning databases and thus it's the administrator's responsibility to ensure that the SQL code remains valid. An alternative that should be noted - and is probably sufficient for ~95% of all setups - is to just execute the SQL manually and deploy synapse after that until there's a better solution.

From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: don't configure the database if `createDatabase == false`
Date: Sun, 22 Dec 2024 02:27:00 +0000
Message-ID: <268849.c2558304704@nixpkgs.nixlore.dev>
In-Reply-To: <268849@nixpkgs.nixlore.dev>
References: <268849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268849#issuecomment-2558304704
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 took me a bit to find something ergonomic, pushed a patch which i think does a good job.

if `services.gitea.database.createDatabase == false`, then the module just doesn't default any of the `services.gitea.database` connection settings. then, typical use case looks like:

```nix
services.gitea.enable = true;
services.gitea.database.type = "postgres";
services.gitea.database.createDatabase = false;
# if eval'd here, user will see an error about `config.services.gitea.database.{name,user,...}` being referenced but not defined
services.gitea.database.name = "gitea";
services.gitea.database.user = "git";
services.gitea.database.socket = "/run/postgresql";
# then user is expected to manually configure services.postgresql, and define a `requires` from gitea onto postgresql if applicable
```
